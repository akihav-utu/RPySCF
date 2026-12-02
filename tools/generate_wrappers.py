#!/usr/bin/env python
"""Generate R wrapper functions with roxygen help for selected PySCF objects.

Reads tools/wrapper_spec.json, inspects the installed PySCF (signatures,
docstrings, attribute defaults) and writes one R file per spec entry
(R/gto.R, R/scf.R, ...). Run from the package root with a Python that has
PySCF:

    python tools/generate_wrappers.py           # (re)write the R files
    python tools/generate_wrappers.py --check   # exit 1 if they would change

Afterwards run roxygen2::roxygenise() to rebuild man/*.Rd and NAMESPACE.

Conventions of the generated R code
* R name = Python path below 'pyscf' with '.' -> '_' (gto.M -> gto_M).
* kind 'function': R formals follow the Python signature; only arguments
  the caller supplies are sent, so Python's own defaults always apply.
* kind 'constructor': positional 'required' arguments go to the Python
  constructor; arguments in '...' are set as attributes on the new object.
* Arguments whose Python default (or prototype attribute) is an int are
  sent as int when the R value is a whole number.
* Docstring text is shown in R syntax (tools/py2r.py): examples become R
  code using the wrappers, names such as scf.hf.SCF become scf$hf$SCF, and
  method signatures and defaults use R values (NULL, TRUE, ...). The run
  stops if an example cannot be translated (add it to py2r.OVERRIDES).
"""
import argparse
import importlib
import inspect
import json
import math
import re
import sys
from pathlib import Path

import pyscf
from pyscf import gto, scf
from pyscf.lib import StreamObject

sys.path.insert(0, str(Path(__file__).resolve().parent))
import py2r  # noqa: E402  (Python code and names in docstrings -> R syntax)
import param_docs as curated_docs  # noqa: E402  (texts for objects without docstrings)
import attr_docs  # noqa: E402  (texts for undocumented attributes)
import method_docs  # noqa: E402  (summaries for methods without docstrings)

ROOT = Path(__file__).resolve().parent.parent
SPEC = ROOT / "tools" / "wrapper_spec.json"

# Prototype objects (Python expressions; MOL, MF, gto, scf, pyscf available) in
# addition to the 'prototypes' of wrapper_spec.json. QMMMGrad takes a gradients
# object; with the default prototype (built from MF) its help page listed the
# attributes of an SCF object.
EXTRA_PROTOTYPES = {
    "pyscf.qmmm.QMMMGrad": "pyscf.qmmm.QMMMGrad(pyscf.grad.RHF(MF))",
}

R_RESERVED = {"if", "else", "repeat", "while", "function", "for", "next",
              "break", "TRUE", "FALSE", "NULL", "Inf", "NaN", "NA", "in",
              "NA_integer_", "NA_real_", "NA_character_", "NA_complex_"}
R_NAME_RE = re.compile(r"^[A-Za-z][A-Za-z0-9._]*$")

COMMON_PARAM_DOCS = {
    "mol": "A built PySCF \\code{Mole} object, see \\code{\\link{gto_M}}.",
}

SIMPLE = (bool, int, float, str, type(None))


# --------------------------------------------------------------------------
# Python object lookup

def resolve(path):
    """'pyscf.gto.mole.Mole.build' -> the Python object. A function that has
    the same name as a submodule (pyscf.gto.eval_gto, pyscf.scf.smearing,
    pyscf.df.autoaux) is the attribute of the parent module, not the module."""
    parts = path.split(".")
    if len(parts) > 1:
        try:
            parent = importlib.import_module(".".join(parts[:-1]))
            obj = getattr(parent, parts[-1], None)
            if obj is not None and not inspect.ismodule(obj):
                return obj
        except ImportError:
            pass
    for i in range(len(parts), 0, -1):
        try:
            obj = importlib.import_module(".".join(parts[:i]))
        except ImportError:
            continue
        for p in parts[i:]:
            obj = getattr(obj, p)
        return obj
    raise ImportError(path)


def is_int(v):
    return isinstance(v, int) and not isinstance(v, bool)


# --------------------------------------------------------------------------
# Docstring parsing (PySCF uses 'Args:/Kwargs:/Attributes:/Returns:' blocks
# with 'name : type' entries and indented descriptions)

SECTION_NAMES = {
    "args": "params", "arguments": "params", "parameters": "params",
    "kwargs": "params", "keyword args": "params", "attributes": "attrs",
    "returns": "returns", "return": "returns", "examples": "examples",
    "example": "examples", "note": "other", "notes": "other",
    "see also": "other", "saved results": "other",
}
SECTION_RE = re.compile(
    r"^(?:input\s+)?(%s)(?:\s+for\s+[\w .,()-]+)?\s*:{0,2}\s*$" % "|".join(
        re.escape(k) for k in sorted(SECTION_NAMES, key=len, reverse=True)),
    re.I)
ENTRY_RE = re.compile(r"^([A-Za-z_]\w*)\s*(?::\s*(.*)|\((.*)\)\s*:?)$")


def indent(line):
    return len(line) - len(line.lstrip())


def parse_entries(body):
    nonblank = [l for l in body if l.strip()]
    if not nonblank:
        return {}
    base = indent(nonblank[0])          # indentation of the first entry
    entries, cur = {}, None
    for l in body:
        if not l.strip():
            continue
        if indent(l) < base:             # dedented text ends the section
            break
        if indent(l) == base:
            m = ENTRY_RE.match(l.strip())
            cur = m.group(1) if m else None
            if m:
                entries[cur] = [(m.group(2) if m.group(2) is not None else m.group(3) or "").strip(), []]
            continue
        if cur:
            entries[cur][1].append(l.strip())
    return {k: (t, " ".join(d).strip()) for k, (t, d) in entries.items()}


def parse_doc(doc):
    out = {"intro": [], "params": {}, "attrs": {}, "returns": [],
           "examples": [], "other": []}
    cur, body = "intro", []

    def flush():
        if cur in ("params", "attrs"):
            out[cur].update(parse_entries(body))
        else:
            out[cur].extend(body)

    for ln in (doc or "").expandtabs().splitlines():
        m = SECTION_RE.match(ln.strip())
        if m:
            flush()
            cur, body = SECTION_NAMES[m.group(1).lower()], []
        else:
            body.append(ln)
    flush()
    return out


def first_paragraph(lines):
    """First paragraph of prose; paragraphs of '>>>' example code are skipped."""
    para = []
    for l in list(lines) + [""]:
        if not l.strip():
            if para and not para[0].startswith(">>>"):
                break
            para = []
            continue
        para.append(l.strip())
    return " ".join(para)


def plain_title(text):
    """Title text: ReST roles reduced to their content, first sentence only."""
    text = RST_ROLE.sub(lambda m: m.group(1) or m.group(2) or m.group(3), text)
    return first_sentence(text)


def first_sentence(text, maxlen=90):
    m = re.match(r"(.+?[.!?])(\s|$)", text)
    s = (m.group(1) if m else text).strip().rstrip(".")
    if len(s) <= maxlen:
        return s
    return s[:maxlen - 3].rsplit(" ", 1)[0].rstrip(" ,;:") + "..."


# --------------------------------------------------------------------------
# Rd text helpers

def rd_escape(s):
    s = s.replace("\\", "\\\\").replace("{", "\\{").replace("}", "\\}")
    s = s.replace("%", "\\%")
    return s.replace("@", "@@")  # roxygen tag character


RST_ROLE = re.compile(
    r":(?:py:)?(?:class|func|attr|meth|mod|data|obj|math|ref):`~?([^`]+)`"
    r"|``([^`]+)``|`([^`]+)`")


PAGE = {"module": "pyscf"}      # module of the page being written (py2r context)


def _role_code(m):
    """Contents of a ReST role or literal, in R syntax (math is kept)."""
    inner = m.group(1) or m.group(2) or m.group(3)
    if m.group(0).startswith((":math:", ":py:math:")):
        return inner
    return py2r.code_ref(inner, PAGE["module"])


def rd_text(s):
    """Plain docstring text -> Rd text; ReST roles become \\code{}, and
    Python names and calls are written in R syntax. Example code ('>>>')
    run into a description is left to the section 'PySCF documentation'."""
    if ">>>" in s:
        s = _sentence(s[:s.index(">>>")].rstrip()) + \
            " See the examples in section 'PySCF documentation'."
    m = re.search(r"={4,}", s)      # an RST table run into a description
    if m:
        s = _sentence(s[:m.start()].rstrip()) + \
            " The possible values are listed in a table in section 'PySCF documentation'."
    out, pos = [], 0
    for m in RST_ROLE.finditer(s):
        out.append(rd_escape(py2r.prose(s[pos:m.start()], PAGE["module"])))
        out.append("\\code{" + rd_escape(_role_code(m)) + "}")
        pos = m.end()
    out.append(rd_escape(py2r.prose(s[pos:], PAGE["module"])))
    return "".join(out).strip()


def doc_text(s):
    """Plain docstring text (no Rd markup) with ReST roles removed and the
    Python names and calls in R syntax, for the verbatim docstring."""
    out, pos = [], 0
    for m in RST_ROLE.finditer(s):
        out.append(py2r.prose(s[pos:m.start()], PAGE["module"]))
        code = _role_code(m)
        out.append("'...'" if code == "..." else code)   # R's dots, quoted in prose
        pos = m.end()
    out.append(py2r.prose(s[pos:], PAGE["module"]))
    return "".join(out)


def _sentence(text):
    text = text.strip()
    return text if not text or text[-1] in ".!?:" else text + "."


ADDRESS_RE = re.compile(r" at 0x[0-9a-fA-F]+>")


def no_address(text):
    """Drop memory addresses from object reprs, so output is reproducible."""
    return ADDRESS_RE.sub(">", text)


def py_repr(v, maxlen=60):
    r = no_address(repr(v))
    return r if len(r) <= maxlen else r[:maxlen - 3] + "..."


def is_literal_default(v):
    """True for values that read as a default setting rather than a computed
    result: None, bool, int, str, and floats with at most 6 significant digits
    (1e-07, 0.5). Computed energies of the prototype run are not shown."""
    if isinstance(v, (bool, int, str, type(None))):
        return True
    if isinstance(v, float):
        return float(f"{v:.6g}") == v
    return False


def r_default(v):
    """Python default -> (R expression or None if required, Python repr)."""
    if v is inspect.Parameter.empty:
        return None, None
    if v is None:
        return "NULL", "None"
    if isinstance(v, bool):
        return ("TRUE" if v else "FALSE"), repr(v)
    if is_int(v):
        return f"{v}L", repr(v)
    if isinstance(v, float):
        if math.isnan(v):
            return "NaN", repr(v)
        if math.isinf(v):
            return ("Inf" if v > 0 else "-Inf"), repr(v)
        return repr(v), repr(v)
    if isinstance(v, str):
        return json.dumps(v), repr(v)
    return "NULL", py_repr(v)   # not representable in R: shown as NULL


def r_repr(v, int_suffix=True):
    """A default value as shown in the help: R syntax where possible.
    Attribute defaults are shown without the 'L' of R integers, since
    assigning an attribute converts whole numbers itself."""
    if not int_suffix and isinstance(v, int) and not isinstance(v, bool):
        return str(v)
    r = py2r.r_value(v)
    return r if r is not None else py_repr(v)


def r_signature(fn):
    """'(dm0 = NULL, ...)' for a method (self dropped)."""
    try:
        params = list(inspect.signature(fn).parameters.values())[1:]
    except (TypeError, ValueError):
        return "(...)"
    out, dots = [], False
    for p in params:
        if p.kind in (p.VAR_POSITIONAL, p.VAR_KEYWORD):
            if not dots:
                out.append("...")
                dots = True
            continue
        if p.default is p.empty:
            out.append(r_name(p.name))
        else:
            d = py2r.r_value(p.default)
            if d is None:      # no R literal (array, function, object)
                d = "<" + {"ndarray": "array"}.get(type(p.default).__name__,
                                                   type(p.default).__name__) + ">"
            out.append(f"{r_name(p.name)} = {d}")
    return "(" + ", ".join(out) + ")"


def r_name(py_name):
    if R_NAME_RE.match(py_name) and py_name not in R_RESERVED:
        return py_name
    return py_name.lstrip("_") + "_"


# --------------------------------------------------------------------------
# Sections shared by all wrappers

def _method_note(items):
    """Note above the Methods list naming the methods without a PySCF docstring,
    grouped by where their summary comes from (tools/method_docs.py)."""
    groups = {"source": [], "untested": [], "prose": []}
    for _, _, basis, name in items:
        if basis in groups:
            groups[basis].append(f"\\code{{${name}}}")
    what = {"source": "reconstructed from the PySCF source code and tested to work",
            "untested": "reconstructed from the PySCF source code, not tested",
            "prose": "taken from the PySCF help prose of the function the method calls"}
    parts = [f"{', '.join(v)} {what[k]}" for k, v in groups.items() if v]
    if not parts:
        return ""
    return ("(Methods without a PySCF docstring; summaries of " + "; of ".join(parts) + ".)")


def _report_missing_method(w, cls_path, cls, name, fn):
    """With RPYSCF_METHOD_REPORT=<file>, list methods still without a summary."""
    import os
    path = os.environ.get("RPYSCF_METHOD_REPORT")
    if not path:
        return
    with open(path, "a") as fh:
        fh.write("\t".join([w["r_name"], cls_path or "", name,
                             method_docs.function_key(cls, name, fn)]) + "\n")


def method_sections(w, spec):
    lines = []
    cls_path = w.get("methods_of")
    if not cls_path:
        return lines
    cls = w.get("_methods_cls") or resolve(cls_path)
    names = w.get("methods", [])
    if names == "@auto":                # public methods of the PySCF classes in the MRO
        found = set()
        for c in cls.__mro__:
            if not c.__module__.startswith("pyscf") or c.__module__.startswith("pyscf.lib"):
                continue
            found.update(n for n, v in vars(c).items()
                         if not n.startswith("_") and inspect.isfunction(v))
        names = sorted(found)
    elif isinstance(names, str):        # "@set" or "@set+extra1+extra2"
        set_name, *extra = names[1:].split("+")
        names = spec["method_sets"][set_name] + extra
    items = []
    for name in names:
        obj = inspect.getattr_static(cls, name, None)
        if obj is None:
            print(f"  warning: {cls_path} has no method {name}", file=sys.stderr)
            continue
        fn = getattr(cls, name)
        sig = r_signature(fn)
        summary = rd_text(first_sentence(first_paragraph(
            parse_doc(inspect.getdoc(fn))["intro"]), 200))
        basis = None
        if not summary:      # no docstring: tools/method_docs.py (Rd text)
            summary, basis = method_docs.summary(
                cls, cls_path, name, fn,
                lambda d: rd_text(first_sentence(first_paragraph(parse_doc(d)["intro"]), 200)))
            if not summary:
                _report_missing_method(w, cls_path, cls, name, fn)
        items.append((f"${name}{sig}", summary, basis, name))
    if items:
        lines.append("@section Methods:")
        lines.append(f"Methods of the returned \\code{{{cls_path}}} object, "
                     "called with \\code{$} and the Python argument names. Their "
                     "arguments are converted like those of the wrappers "
                     "(\\code{\\link{pyscf_conversion}}):")
        note = _method_note(items)
        if note:
            lines.append(note)
        lines.append("\\describe{")
        for code, summ, _, _ in items:
            lines.append(f"  \\item{{\\code{{{rd_escape(code)}}}}}"
                         f"{{{summ or 'See the PySCF documentation.'}}}")
        lines.append("}")
    props = []
    for name, given in dict(w.get("properties", {})).items():
        obj = inspect.getattr_static(cls, name, None)
        if obj is None:
            print(f"  warning: {cls_path} has no property {name}", file=sys.stderr)
            continue
        doc = given or first_sentence(first_paragraph(
            parse_doc(inspect.getdoc(obj) if isinstance(obj, property) else "")["intro"]), 200)
        props.append((name, doc))
    if props:
        lines.append("")
        lines.append("@section Properties:")
        lines.append("Read-only values of the returned object, e.g. "
                     f"\\code{{x${props[0][0]}}}:")
        lines.append("\\describe{")
        for name, doc in props:
            lines.append(f"  \\item{{\\code{{{name}}}}}{{{rd_text(doc) or 'See the PySCF documentation.'}}}")
        lines.append("}")
    return lines


def attribute_section(proto, cls_doc, inherited=(), python=""):
    """Simple-valued public attributes of a prototype object, with docs.
    Names in `inherited` take their value from the Mole (no default shown).
    Attributes without a docstring entry get the text of tools/attr_docs.py."""
    documented = parse_doc(cls_doc)["attrs"]
    cls = type(proto)
    rows = []
    names = list(documented) + sorted(
        n for n in dir(proto) if not n.startswith("_") and n not in documented)
    for n in names:
        static = inspect.getattr_static(cls, n, None)
        if isinstance(static, property) or callable(static):
            continue
        try:
            v = getattr(proto, n)
        except Exception:
            continue
        if callable(v) and n not in documented:
            continue
        if not isinstance(v, SIMPLE) and n not in documented:
            continue
        typ, desc = documented.get(n, ("", ""))
        text = _sentence(rd_text(f"{_sentence(typ)} {desc}" if typ and desc else (typ or desc)))
        default = f"(Installed default: \\code{{{rd_escape(r_repr(v, False))}}}.)" \
            if is_literal_default(v) and n not in ("chkfile",) + tuple(inherited) else ""
        if not text and not default:   # would read "See the PySCF documentation."
            text = attr_docs.attr_text(python, n)   # Rd text with marker (tools/attr_docs.py)
        rows.append((n, " ".join(x for x in (text, default) if x)))
    if not rows:
        return []
    out = ["@section Attributes:",
           "Attributes of the returned object; they can be given in \\code{...} "
           "or changed later with \\code{x$name <- value}. Defaults are those of "
           "the installed PySCF.",
           "\\describe{"]
    for n, text in rows:
        out.append(f"  \\item{{\\code{{{n}}}}}{{{text or 'See the PySCF documentation.'}}}")
    out.append("}")
    return out


def provenance_paragraph(doc, python, kind, has_methods):
    """First Details paragraph: where the texts of the page come from."""
    ver = pyscf.__version__
    lic = "copyright the PySCF developers, Apache License 2.0"
    meth = " and of the methods of the returned object" if has_methods else ""
    if doc:
        text = (f"Source of the documentation: the texts on this page are based on the PySCF "
                f"{ver} docstrings of \\code{{{python}}}{meth} ({lic}; original documentation "
                "at \\url{https://pyscf.org}), with Python names and calls written in R. "
                "RPySCF added the notes on calling from R, some page titles, the texts marked "
                "[Reconstructed based on pyscf source code ...] or [Taken from pyscf help prose]")
        text += (", and the method summaries named in the note above the Methods list."
                 if has_methods else ".")
    else:
        text = (f"Source of the documentation: PySCF {ver} has no docstring for "
                f"\\code{{{python}}}; the description and argument texts on this page were "
                "written for RPySCF from the PySCF source code and are marked "
                "[Reconstructed based on pyscf source code ...].")
        if has_methods:
            text += (" Method summaries not named in the note above the Methods list are taken "
                     f"from the PySCF docstrings of the methods ({lic}).")
    return text


def python_doc_section(doc, python, r_name=""):
    if not doc:
        return []
    doc = py2r.add_prompts(doc)
    text = doc_text(doc) if ">>>" not in doc else None
    if text is None:
        text, ok = py2r.code_block(_strip_roles(doc), r_name, PAGE["module"])
        if not ok:
            bad = "\n".join(f"  {p}: {src}" for p, src in py2r.UNTRANSLATED)
            raise SystemExit("docstring examples that cannot be written in R "
                             "(add them to OVERRIDES in tools/py2r.py):\n" + bad)
    examples = ">>>" in doc
    out = ["@section PySCF documentation:",
           f"Docstring of \\code{{{python}}} (PySCF {pyscf.__version__}), with "
           "the Python names and calls in it written in R"
           + (". The examples are R code using the RPySCF wrappers, shown with "
              "R's prompts (\\code{>}, \\code{+}); the lines after them are "
              "the output printed by PySCF." if examples else "."),
           "\\preformatted{"]
    out += [rd_escape(l.rstrip()) for l in text.replace("\x00", "").splitlines()]
    out.append("}")
    return out


def _strip_roles(doc):
    """ReST roles in the prose of a docstring with examples, in R syntax
    (the '>>>' lines are left to py2r.code_block)."""
    return "\n".join(l if re.match(r"^\s*(>>>|\.\.\.)", l) else
                      RST_ROLE.sub(_role_code, l) for l in doc.split("\n"))


# --------------------------------------------------------------------------
# One wrapper

def _signature_params(obj):
    """Parameters of a callable; None if Python cannot tell."""
    try:
        params = list(inspect.signature(obj).parameters.values())
    except (TypeError, ValueError):
        return None
    if params and params[0].name == "self":
        params = params[1:]
    return params


def _is_int_param(p, doc_params, proto, int_names):
    if is_int(p.default):
        return True
    if proto is not None and is_int(getattr(proto, p.name, None)):
        return True
    typ = doc_params.get(p.name, ("", ""))[0].strip().lower()
    if re.match(r"^int\b", typ):
        return True
    return (p.default is inspect.Parameter.empty or p.default is None) and p.name in int_names


def wrapper(w, spec, ns):
    """R code for one wrapper; returns (text, manifest row)."""
    python = w["python"]
    module, attr = python.rsplit(".", 1)
    PAGE["module"] = module
    target = resolve(python)
    doc = inspect.getdoc(target) or ""
    parsed = parse_doc(doc)
    if "_proto" in w:
        proto = w["_proto"]
    else:
        proto = eval(w["prototype"], ns) if "prototype" in w else None
    kind = w["kind"]
    int_names = set(spec.get("int_names", []))
    V = inspect.Parameter

    # ---- formals
    if kind == "function" or (kind == "constructor" and "required" not in w):
        sig_obj = resolve(w.get("signature_from", python))
        params = _signature_params(sig_obj)
        if params is None:
            params = [V("args", V.VAR_POSITIONAL), V("kwargs", V.VAR_KEYWORD)]
        if kind == "function" and inspect.isfunction(sig_obj) and \
                "." in sig_obj.__qualname__ and "<locals>" not in sig_obj.__qualname__ \
                and params and params[0].name in ("mol", "mf"):
            params = params[1:]                       # method: drop self
        drop = set(w.get("drop", []))
        params = [p for p in params if p.name not in drop]
        named = [p for p in params if p.kind in (p.POSITIONAL_OR_KEYWORD,
                                                  p.KEYWORD_ONLY)]
        has_dots = kind == "constructor" or w.get("dots", False) or any(
            p.kind in (p.VAR_POSITIONAL, p.VAR_KEYWORD) for p in params)
        first = w.get("first", [])
        named.sort(key=lambda p: first.index(p.name) if p.name in first
                   else len(first))
        doc_src = resolve(w["doc_params_from"]) if "doc_params_from" in w else None
        doc_params = parse_doc(inspect.getdoc(doc_src))["params"] if doc_src \
            else parsed["params"]
        if kind == "constructor" and inspect.isclass(target):
            doc_params = {**parse_doc(inspect.getdoc(target.__init__))["params"],
                          **doc_params}
    else:  # constructor with explicit positional arguments
        named = [V(n, V.POSITIONAL_OR_KEYWORD) for n in w.get("required", [])]
        has_dots, doc_params = True, dict(parsed["params"])
        if inspect.isclass(target):
            doc_params = {**parse_doc(inspect.getdoc(target.__init__))["params"], **doc_params}

    formals, param_docs, int_args, renames = [], [], [], {}
    for p in named:
        rn = r_name(p.name)
        if rn != p.name:
            renames[rn] = p.name
        rdef, pydef = r_default(p.default)
        formals.append(rn if rdef is None else f"{rn} = {rdef}")
        proto_val = getattr(proto, p.name, None) if proto is not None else None
        if _is_int_param(p, doc_params, proto, int_names):
            int_args.append(p.name)
        if p.name in COMMON_PARAM_DOCS:
            text = COMMON_PARAM_DOCS[p.name]
        else:
            typ, desc = doc_params.get(p.name, ("", ""))
            if not (typ or desc) and kind == "constructor":   # documented as an attribute
                typ, desc = parsed["attrs"].get(p.name, ("", ""))
            if not (typ or desc) and kind == "constructor":   # ... or in a parent class
                typ, desc = _inherited_doc(w.get("_methods_cls") or
                                           (target if inspect.isclass(target) else None), p.name)
            text = rd_text(f"{_sentence(typ)} {desc}" if typ and desc else (typ or desc))
            if not text:     # docstring has no entry: curated text (tools/param_docs.py)
                text = _curated_param(p.name, python, w.get("signature_from", python))
            if pydef is not None:
                extra = f"PySCF default: \\code{{{rd_escape(r_repr(p.default))}}}"
                if pydef == "None" and proto is not None and \
                        is_literal_default(proto_val) and proto_val is not None:
                    extra += (f", i.e. keep the attribute of \\code{{{type(proto).__name__}}}"
                              f" (\\code{{{rd_escape(r_repr(proto_val))}}})")
                text = (_sentence(text) + " " if text else "") + extra + "."
            if not text:
                text = "See the PySCF documentation."
        param_docs.append(f"@param {rn} {text}")
    if has_dots:
        formals.append("...")
        dots_doc = w.get("dots_doc") or (
            "Attributes to set on the new object, as with \\code{x$set(name = value)}; "
            "see section 'Attributes'." if kind == "constructor"
            else "Further arguments passed to the Python function.")
        param_docs.append(f"@param ... {dots_doc}")

    # ---- body
    int_vec = "character()" if not int_args else \
        "c(" + ", ".join(json.dumps(a) for a in int_args) + ")"
    body = []
    if renames:
        body.append("  args <- .supplied_args(%s)" %
                    ("dots = FALSE" if kind == "constructor" else ""))
        for rn, pn in renames.items():
            body.append(f"  names(args)[names(args) == {json.dumps(rn)}] <- {json.dumps(pn)}")
        argexpr = "args"
    else:
        argexpr = ".supplied_args(dots = FALSE)" if kind == "constructor" \
            else ".supplied_args()"
    call = f'.pyscf_call({json.dumps(module)}, {json.dumps(attr)}, {argexpr}'
    if int_args:
        call += f",\n              int_args = {int_vec}"
    call += ")"
    if kind == "constructor":
        body.append(f"  obj <- {call}")
        body.append("  .pyscf_set(obj, list(...))")
    else:
        body.append(f"  {call}")

    title = w.get("title") or plain_title(first_paragraph(parsed["intro"]))
    if not title and kind == "constructor" and w.get("_methods_cls") is not None:
        cls = w["_methods_cls"]
        own = cls.__dict__.get("__doc__")          # the class's own docstring only
        title = plain_title(first_paragraph(parse_doc(inspect.cleandoc(own))["intro"])) \
            if own else ""
        if not title:
            title = f"Create a {_qualpath(cls).replace('pyscf.', '', 1)} object"
    curated = curated_docs.DESCRIPTIONS.get(python, "")
    if curated and (not title or title in ("PySCF class", "PySCF function")
                    or title.startswith("Create a ")) and not w.get("title"):
        title = _plain_first_sentence(curated)
    if not title:
        title = "PySCF class" if inspect.isclass(target) else "PySCF function"
    manifest = {"r_name": w["r_name"], "python": python, "kind": kind, "title": title,
                "file": w.get("_file", ""),
                "signature_from": w.get("signature_from", python)
                if not (kind == "constructor" and "required" in w) else python,
                "py_args": ";".join(p.name for p in named),
                "rdname": w.get("rdname", w["r_name"])}

    # ---- documentation
    if w.get("rdname", w["r_name"]) != w["r_name"]:
        rd = [f"@rdname {w['rdname']}", "@export"]
    else:
        intro = first_paragraph(parsed["intro"])
        rd = [rd_text(title) + f" (\\code{{{python}}})", ""]
        intro_rd = rd_text(intro) if intro else curated   # curated text is Rd already
        rd.append((intro_rd + " " if intro_rd else "")
                  + f"R interface to the Python object \\code{{{python}}}.")
        if w.get("aliases"):
            rd.append("The same Python object is also available as "
                      + ", ".join(f"\\code{{{a}}}" for a in w["aliases"])
                      + " (R: " + ", ".join(f"\\code{{{r}}}" for r in w["alias_r"]) + ").")
        rd.append("")
        rd.append(provenance_paragraph(doc, python, kind,
                                       kind == "constructor" and bool(w.get("methods_of"))))
        rd.append("")
        if kind == "function":
            rd.append("Arguments are passed to Python by name. Only the arguments "
                      "you supply are sent, so omitted ones take the PySCF defaults "
                      "(shown in the usage when they can be written in R; "
                      "\\code{NULL} stands for Python \\code{None}).")
        else:
            req = ", ".join(f"\\code{{{p.name}}}" for p in named)
            call = f"{_direct(w, module, attr)}({', '.join(r_name(p.name) for p in named)})"
            rd.append(f"Creates the Python object{' from ' + req if req else ''} and "
                      "then sets the attributes given in \\code{...}, the same as "
                      f"\\code{{{call}$set(...)}}.")
        if int_args:
            rd.append("Whole numbers given for "
                      + ", ".join(f"\\code{{{a}}}" for a in int_args)
                      + " are sent as Python \\code{int}.")
        if kind == "constructor":
            rd.append("Attributes that hold an \\code{int} in PySCF also receive "
                      "whole numbers as \\code{int}.")
        rd.append("R matrices are sent as C-contiguous NumPy arrays.")
        rd.append("")
        rd += param_docs
        ret = w.get("returns") or rd_text(first_paragraph(parsed["returns"])) or (
            f"A \\code{{{w['methods_of']}}} object." if kind == "constructor"
            and w.get("methods_of") else
            "The Python return value, converted to R where possible.")
        rd.append(f"@return {ret}")
        rd += method_sections(w, spec)
        if kind == "constructor" and proto is not None:
            cls_doc = inspect.getdoc(type(proto)) or doc
            inherited = ("verbose", "max_memory") if "mol" in w.get("required", []) else ()
            rd += attribute_section(proto, cls_doc, inherited, python)
        rd += python_doc_section(doc, python, w["r_name"])
        parts = module.split(".")
        top = parts[1] if len(parts) > 1 else parts[0]          # 'pyscf' itself
        group = w.get("_file", top)
        topic = w.get("_topic", top)
        direct = _direct(w, module, attr)
        rd.append(f"@seealso \\code{{\\link{{{topic}}}}} for an overview of all "
                  f"\\code{{{group}}} wrappers; \\code{{{direct}}} "
                  "for direct access to the Python object.")
        rd.append("@noMd")
        rd.append("@export")
        if w.get("examples"):
            rd.append("@examplesIf RPySCF::pyscf_available()")
            rd += w["examples"]

    out = ["#' " + l if l else "#'" for l in rd]
    out.append(wrap_formals(w["r_name"], formals))
    out += body
    out.append("}")
    return "\n".join(out) + "\n", manifest


def _plain_first_sentence(rd, maxlen=90):
    """First sentence of an Rd text, without markup, for a title."""
    t = re.sub(r"\\code\{\\link\{([^{}]*)\}\}", r"\1", rd)
    t = re.sub(r"\\(?:code|emph|link)\{([^{}]*)\}", r"\1", t)
    t = t.replace("\\%", "%")
    m = re.match(r"(.+?[.;:])(\s|$)", t)
    t = (m.group(1) if m else t).rstrip(".;:").strip()
    return t if len(t) <= maxlen else t[:maxlen - 3].rsplit(" ", 1)[0] + "..."


def _inherited_doc(cls, name):
    """(type, description) of `name` from the Args/Attributes of the PySCF
    classes in the MRO of `cls` (also their __init__), else ("", "")."""
    if cls is None:
        return "", ""
    for c in cls.__mro__:
        if not c.__module__.startswith("pyscf"):
            continue
        for d in (c.__dict__.get("__doc__"), getattr(c.__dict__.get("__init__"), "__doc__", None)):
            if not d:
                continue
            p = parse_doc(inspect.cleandoc(d))
            e = p["params"].get(name) or p["attrs"].get(name)
            if e and (e[0] or e[1]):
                return e
    return "", ""


def _curated_param(name, *paths):
    for path in paths:
        t = curated_docs.BY_FUNCTION.get(path, {}).get(name)
        if t:
            return t
    t = curated_docs.COMMON.get(name, "")
    if t:
        return t
    for path in paths:          # texts with a marker ([Reconstructed ...] / [Taken from ...])
        texts = curated_docs.ARG_TEXTS.get(path, {})
        t = texts.get(name) or texts.get(r_name(name))   # key may be the R name (_atm -> atm_)
        if t:
            return t
    return ""


def _direct(w, module, attr):
    """R expression for the Python object itself: scf$HF, pyscf_import("dft")$RKS."""
    parts = module.split(".")
    top = parts[1] if len(parts) > 1 else parts[0]
    sub = module.replace("pyscf.", "", 1) if len(parts) > 1 else module
    return (f"{sub}${attr}" if (w.get("_exported", True) and sub == top)
            or module == "pyscf" else f"pyscf_import(\"{sub}\")${attr}")


def wrap_formals(name, formals, width=80):
    """'name <- function(a, b, ...) {' wrapped at `width` columns."""
    head = f"{name} <- function("
    lines, cur = [], head
    for i, f in enumerate(formals):
        piece = f + (", " if i < len(formals) - 1 else ") {")
        if len(cur) + len(piece.rstrip()) > width and cur.strip() != head.strip():
            lines.append(cur.rstrip())
            cur = " " * len(head)
        cur += piece
    if not formals:
        cur += ") {"
    lines.append(cur)
    return "\n".join(lines)


# --------------------------------------------------------------------------
# Discovery of the public API of a module

def _qualpath(cls):
    """Dotted name of a class, for display (classes built inside functions
    get their module and class name only)."""
    q = cls.__qualname__
    if "<locals>" in q:
        q = q.rsplit(".", 1)[-1]
    return f"{cls.__module__}.{q}"


def _try_proto(make):
    try:
        return make()
    except Exception:
        return None


def discover(prefix, auto, spec, ns):
    """Wrapper entries for every public PySCF function/class of a module."""
    mod = importlib.import_module(auto["module"])
    skip = set(auto.get("skip", []))
    groups = {}                                  # id(obj) -> [names]
    objs = {}
    for name in sorted(dir(mod)):
        if name.startswith("_") or name in skip:
            continue
        obj = getattr(mod, name)
        if inspect.ismodule(obj) or not callable(obj):
            continue                             # submodules, constants
        if not (getattr(obj, "__module__", "") or "").startswith("pyscf"):
            continue                             # re-exported non-PySCF names
        if inspect.isclass(obj) and issubclass(obj, BaseException):
            continue
        groups.setdefault(id(obj), []).append(name)
        objs[id(obj)] = obj
    entries = []
    for key, names in groups.items():
        obj = objs[key]
        canon = getattr(obj, "__name__", None)
        if canon not in names:
            canon = sorted(names, key=lambda n: (n.endswith("_"), len(n), n))[0]
        ordered = [canon] + [n for n in names if n != canon]
        base = {"_obj": obj}
        params = _signature_params(obj) or []
        named = [p for p in params if p.kind in (p.POSITIONAL_OR_KEYWORD, p.KEYWORD_ONLY)]
        proto_expr = spec.get("prototypes", {}).get(f"{auto['module']}.{canon}")

        def make_proto():
            if proto_expr:
                return _try_proto(lambda: eval(proto_expr, ns))
            return (_try_proto(lambda: obj(ns["MF"])) or _try_proto(lambda: obj(ns["MOL"]))
                    or (_try_proto(obj) if inspect.isclass(obj) else None))

        if inspect.isclass(obj):
            proto = make_proto()
            base.update(kind="constructor", _proto=proto, _methods_cls=obj,
                        methods_of=_qualpath(obj), methods="@auto")
            if proto is not None and isinstance(proto, StreamObject):
                base["methods"] = _method_set_for(proto, spec)
        elif [p.name for p in named] == ["mol"] and any(
                p.kind == p.VAR_POSITIONAL for p in params):
            proto = _try_proto(lambda: obj(ns["MOL"]))
            base.update(kind="constructor", required=["mol"], _proto=proto)
            if proto is not None:
                base["methods_of"] = _qualpath(type(proto))
                base["_methods_cls"] = type(proto)
                base["methods"] = _method_set_for(proto, spec)
        elif canon[:1].isupper():
            # PySCF factory convention: an uppercase function such as cc.CCSD(mf)
            # returns a solver object. Treat it as a constructor when it does.
            proto = make_proto()
            if isinstance(proto, StreamObject):
                base.update(kind="constructor", _proto=proto, _methods_cls=type(proto),
                            methods_of=_qualpath(type(proto)),
                            methods=_method_set_for(proto, spec))
            else:
                base["kind"] = "function"
        else:
            base["kind"] = "function"
        for i, n in enumerate(ordered):
            e = dict(base, r_name=f"{prefix}_{n}", python=f"{auto['module']}.{n}")
            if i == 0 and len(ordered) > 1:
                e["aliases"] = ordered[1:]
                e["alias_r"] = [f"{prefix}_{a}" for a in ordered[1:]]
            if i > 0:
                e["rdname"] = f"{prefix}_{canon}"
            entries.append(e)
    entries.sort(key=lambda e: (e.get("rdname", e["r_name"]).lower(),
                                "rdname" in e, e["r_name"]))
    return entries


def _method_set_for(proto, spec):
    for cls_path, set_name in spec.get("class_method_sets", {}).items():
        if isinstance(proto, resolve(cls_path)):
            extra = [m for m in spec.get("optional_methods", [])
                     if hasattr(type(proto), m)]
            return "@" + "+".join([set_name] + extra)
    return "@auto"


def generate(spec):
    # namespace for prototype expressions: every wrapped module by its short
    # name, a small molecule (MOL) and a converged RHF on it (MF)
    ns = {"gto": gto, "scf": scf, "pyscf": pyscf}
    for fname, f in spec["files"].items():
        if "auto" in f:
            ns[fname] = importlib.import_module(f["auto"]["module"])
    ns["MOL"] = eval(spec["prototype_mol"], ns)
    ns["MF"] = scf.RHF(ns["MOL"]).run()
    files, manifest = {}, []
    seen_lower = {}
    rd_lower = {}            # lower-case help-file name -> help-file name
    module_rows = {}
    # pass 1: the wrappers of all files, so that docstrings can name any of them
    file_entries = {}
    for fname, f in spec["files"].items():
        overrides = {w["python"]: w for w in f.get("wrappers", [])}
        entries = []
        auto = discover(fname, f["auto"], spec, ns) if "auto" in f else []
        auto_by_python = {e["python"]: e for e in auto}
        # curated entries first (in spec order), then everything discovered
        for w in f.get("wrappers", []):
            e = dict(auto_by_python.get(w["python"], {}))
            for k in ("_proto", "methods", "methods_of", "required", "kind"):
                if k in w:
                    e.pop(k, None)
            if "methods_of" in w:
                e.pop("_methods_cls", None)
            e.update(w)
            entries.append(e)
        entries += [e for e in auto if e["python"] not in overrides]
        titles = {**f.get("titles", {}), **f.get("overview", {}).get("titles", {})}
        for w in entries:      # title overrides, shared by all aliases of a page
            rd_key = w.get("rdname", w["r_name"])
            if rd_key in titles and "title" not in w:
                w["title"] = titles[rd_key]
        # Help files are named after the page (rdname). Pages whose names differ
        # only in case would overwrite each other on case-insensitive file
        # systems, so such a page joins the earlier one.
        redirect = {}
        for w in entries:
            rd = redirect.get(w.get("rdname", w["r_name"]), w.get("rdname", w["r_name"]))
            prev = rd_lower.get(rd.lower())
            if prev is not None and prev != rd:
                print(f"  note: help page {rd} shares the page of {prev} "
                      "(names differ only in case)", file=sys.stderr)
                redirect[rd] = prev
                rd = prev
            rd_lower[rd.lower()] = rd
            if rd != w["r_name"]:
                w["rdname"] = rd
                w.pop("aliases", None)
                w.pop("alias_r", None)
        file_entries[fname] = (entries, overrides)
    wrap_map = {}
    for entries, _ in file_entries.values():
        for w in entries:
            wrap_map.setdefault(w["python"], w["r_name"])
            for a, r in zip(w.get("aliases", []), w.get("alias_r", [])):
                wrap_map.setdefault(a if a.startswith("pyscf") else "pyscf." + a, r)
    py2r.configure(wrap_map, exported=[n for n, f in spec["files"].items()
                                       if f.get("exported")] + ["lib"])
    # pass 2: write the pages
    for fname, f in spec["files"].items():
        entries, overrides = file_entries[fname]
        parts = [f"# {f['title']}\n"
                 f"# Generated from PySCF {pyscf.__version__} by the RPySCF wrapper "
                 "generator. Do not edit by hand.\n"]
        file_rows = []
        for w in entries:
            if w["r_name"] in seen_lower.values():
                raise SystemExit(f"duplicate R name: {w['r_name']}")
            seen_lower[w["r_name"].lower() + "/" + w["python"]] = w["r_name"]
            w["_topic"] = _overview_topic(fname, f)
            w["_file"] = fname
            w["_exported"] = bool(f.get("exported"))
            text, row = wrapper(w, spec, ns)
            parts.append(text)
            manifest.append(row)
            file_rows.append(row)
        parts.insert(1, overview_block(fname, f, file_rows))
        module_rows[fname] = file_rows
        print(f"  {fname}: {len(entries)} wrappers "
              f"({len(overrides)} curated)", file=sys.stderr)
        files[ROOT / "R" / f"{fname}.R"] = "\n".join(parts)
    files[ROOT / "inst" / "pyscf_wrappers.csv"] = _manifest_csv(manifest)
    files[ROOT / "R" / "wrapped_modules.R"] = index_block(spec, module_rows)
    names = ", ".join(json.dumps(n) for n in spec.get("int_names", []))
    files[ROOT / "R" / "int_names.R"] = (
        "# Generated by the RPySCF wrapper generator. Do not edit by hand.\n"
        "# Argument names sent as Python int (when given a whole number) if they have\n"
        "# no default value, the default None, or are not in the signature;\n"
        "# see ?pyscf_conversion.\n"
        f".pyscf_int_names <- c({names})\n")
    return files


# --------------------------------------------------------------------------
# Overview page for a module object (?gto, ?scf)

def _and_list(items):
    """'a', 'a and b', 'a, b and c'."""
    return items[0] if len(items) == 1 else ", ".join(items[:-1]) + " and " + items[-1]


def _overview_topic(fname, f):
    """Help topic of a module overview: the exported object name (gto, scf)
    or the Python module name (pyscf.dft, ...)."""
    return fname if f.get("exported") else f"pyscf.{fname}"


def overview_block(fname, f, rows):
    """Roxygen block of a module overview page (?gto, ?scf, ?pyscf.dft, ...)."""
    module = f["auto"]["module"]
    exported = bool(f.get("exported"))
    ov = f.get("overview") or {
        "title": f"The PySCF module {fname}: {f['title']}", "intro": ""}
    mod = importlib.import_module(module)
    by_rd = {}
    for r in rows:
        by_rd.setdefault(r["rdname"], []).append(r)
    if ov.get("sections"):
        sections = [(sec["title"], [re.compile(x) for x in sec["match"]], [])
                    for sec in ov["sections"]]
    else:                         # default: solver objects first, then functions
        sections = [("Methods and solver objects", "constructor", []),
                    ("Functions", "function", [])]
    other = ("Other functions", [], [])
    for rd_name, group in by_rd.items():
        canon = next(r for r in group if r["r_name"] == rd_name)
        pyname = canon["python"].rsplit(".", 1)[1]
        if ov.get("sections"):
            target = next((sec for sec in sections
                           if any(rx.search(pyname) for rx in sec[1])), other)
        else:
            target = next(sec for sec in sections if sec[1] == canon["kind"])
        target[2].append(group)
    if other[2]:
        names = [grp[0]["r_name"] for grp in other[2]]
        print(f"  note: {fname} overview, unassigned: {', '.join(names)}",
              file=sys.stderr)
        sections.append(other)
    consts = sorted(n for n in dir(mod) if not n.startswith("_")
                    and not callable(getattr(mod, n))
                    and not inspect.ismodule(getattr(mod, n)))
    subs = sorted(n for n in dir(mod) if not n.startswith("_")
                  and inspect.ismodule(getattr(mod, n))
                  and getattr(mod, n).__name__.startswith(module + "."))
    main = ov.get("main") or sorted(
        {r["rdname"] for r in rows if r["kind"] == "constructor"},
        key=str.lower)[:3]
    access = fname if exported else f"pyscf_import(\"{fname}\")"   # used inside \code{}
    if exported:
        first = (ov.get("main") or [rows[0]["r_name"]])[0].split("_", 1)[1]
        lead = (f"\\code{{{fname}}} is the Python module \\code{{{module}}} itself. Any of "
                "its attributes is reached with \\code{$} and its Python name, e.g. "
                f"\\code{{{fname}${first}(...)}}. ")
    else:
        lead = (f"The Python module \\code{{{module}}} itself is loaded with "
                f"\\code{{pyscf_import(\"{fname}\")}}; any of its attributes is then "
                "reached with \\code{$} and its Python name. ")
    methods_clause = ("Methods of the returned objects are called with \\code{$}; they are "
                      "listed on the help pages of "
                      + _and_list([f"\\code{{\\link{{{m}}}}}" for m in main])
                      + "; their arguments are converted in the same way "
                      "(\\code{\\link{pyscf_conversion}}).") if main else (
                      "Methods of returned PySCF objects are called with \\code{$}; their "
                      "arguments are converted in the same way "
                      "(\\code{\\link{pyscf_conversion}}).")
    rd = [rd_text(ov["title"]), "",
          lead + ov.get("intro", ""), "",
          f"Every public function and class of \\code{{{module}}} has an R "
          f"wrapper named \\code{{{fname}_<Python name>}} ({len(rows)} for PySCF "
          f"{pyscf.__version__}), each with its own help page, listed below. "
          "The wrappers pass only the arguments you supply, send whole numbers as "
          "Python \\code{int} where PySCF expects one, and send R matrices as "
          "C-contiguous NumPy arrays. Python aliases of one object share a help page. "
          + methods_clause]
    if exported:
        rd += ["", "@format A Python module object (class \\code{python.builtin.module}).",
               f"@usage {fname}"]
    for title, _, groups in sections:
        if not groups:
            continue
        rd += ["", f"@section {rd_text(title)}:", "\\describe{"]
        for group in sorted(groups, key=lambda grp: grp[0]["rdname"].lower()):
            canon = next(r for r in group if r["r_name"] == r["rdname"])
            names = [canon] + [r for r in group if r is not canon]
            label = ", ".join(f"\\code{{\\link{{{r['r_name']}}}}}" for r in names)
            rd.append(f"  \\item{{{label}}}{{{_sentence(rd_text(canon['title']))}}}")
        rd.append("}")
    if subs:
        rd += ["", "@section Submodules:",
               "Load them with \\code{pyscf_import()}, e.g. "
               f"\\code{{pyscf_import(\"{fname}.{subs[0]}\")}}: "
               + ", ".join(f"\\code{{{x}}}" for x in subs) + "."]
    if consts:
        rd += ["", "@section Constants:",
               f"Module-level constants, read as \\code{{{access}$NAME}}: "
               + ", ".join(f"\\code{{{rd_escape(c)}}}" for c in consts) + "."]
    topic = _overview_topic(fname, f)
    rd += ["", "@seealso \\code{\\link{pyscf_wrapped_modules}} for all wrapped modules, "
           "\\code{\\link{pyscf_modules}}, \\code{\\link{pyscf_import}}, and the "
           "vignette \\code{vignette(\"translating-pyscf\", package = \"RPySCF\")}.",
           f"@name {topic}"]
    if exported:
        rd.append(f"@aliases pyscf.{fname}")
    rd.append("@noMd")
    if ov.get("examples"):
        rd += ["@examplesIf RPySCF::pyscf_available()"] + ov["examples"]
    return "\n".join("#' " + l if l else "#'" for l in rd) + "\nNULL\n"


def index_block(spec, module_rows):
    """Generated R file with the help page listing all wrapped modules."""
    rd = ["Index of the PySCF modules wrapped by RPySCF", "",
          "The top level of each listed PySCF module is wrapped: every public "
          "function and class has an R function named \\code{<module>_<Python name>}, "
          "e.g. \\code{dft_RKS()} for \\code{pyscf.dft.RKS}. Each module has an overview "
          "page listing its wrappers. Anything not wrapped (submodules such as "
          "\\code{pyscf.scf.hf}, modules not listed here such as \\code{pyscf.lib}) is "
          "reached with \\code{pyscf_import()}.", "",
          f"@section Wrapped modules (PySCF {pyscf.__version__}):", "\\describe{"]
    total = 0
    for fname, f in spec["files"].items():
        rows = module_rows.get(fname, [])
        total += len(rows)
        topic = _overview_topic(fname, f)
        rd.append(f"  \\item{{\\code{{\\link{{{topic}}}}}}}{{{rd_text(f['title'])} "
                  f"({len(rows)} wrapper{'' if len(rows) == 1 else 's'}).}}")
    rd += ["}", "",
           f"In total {total} wrappers in {len(module_rows)} modules. The list of all "
           "wrappers with their Python objects is in the file "
           "\\code{system.file(\"pyscf_wrappers.csv\", package = \"RPySCF\")}.", "",
           "@seealso \\code{\\link{pyscf_modules}}, \\code{\\link{pyscf_import}}, "
           "\\code{\\link{pyscf_conversion}}.",
           "@name pyscf_wrapped_modules", "@noMd"]
    return ("# Generated by the RPySCF wrapper generator. Do not edit by hand.\n\n"
            + "\n".join("#' " + l if l else "#'" for l in rd) + "\nNULL\n")


def _manifest_csv(rows):
    import csv
    import io
    buf = io.StringIO()
    cols = ["r_name", "python", "kind", "signature_from", "py_args", "rdname", "title", "file"]
    wr = csv.DictWriter(buf, fieldnames=cols, lineterminator="\n")
    wr.writeheader()
    for r in rows:
        wr.writerow(r)
    return buf.getvalue()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--check", action="store_true",
                    help="only report whether the R files are up to date")
    args = ap.parse_args()
    spec = json.loads(SPEC.read_text())
    for k, v in EXTRA_PROTOTYPES.items():
        spec.setdefault("prototypes", {}).setdefault(k, v)
    files = generate(spec)
    stale = [p for p, txt in files.items()
             if not p.exists() or p.read_text() != txt]
    if args.check:
        for p in stale:
            print(f"out of date: {p.relative_to(ROOT)}")
        sys.exit(1 if stale else 0)
    for p, txt in files.items():
        p.parent.mkdir(exist_ok=True)
        p.write_text(txt)
        print(f"wrote {p.relative_to(ROOT)}", file=sys.stderr)


if __name__ == "__main__":
    main()
