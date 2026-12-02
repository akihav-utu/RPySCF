"""Summaries for methods that have no docstring in PySCF 2.15.0 (help section
'Methods'; they read "See the PySCF documentation." before).

summary(cls, name, fn, summarize) returns (Rd text, basis) or ("", None), where
basis is "source" (reconstructed from the PySCF source, tested in R), "untested"
(reconstructed, no test possible) or "prose" (taken from PySCF help prose). Order:
  1. BY_FUNCTION: text for one Python function, key "module.qualname" of the
     function (for methods made in a closure: "<class path>.<name>").
  2. Automatic: the method calls a documented module-level function of the same
     name (e.g. CCSD.get_t1_diagnostic -> cc.ccsd.get_t1_diagnostic); the first
     sentence of that docstring (basis "prose").
  3. BY_NAME: one text per method name, with FAMILY rules by class path for
     groups where it differs (first match wins).
The help page gets one note above the Methods list that names the methods whose
summary is reconstructed or taken from prose (no marker per item).
Texts: tools/method_docs_<group>.py (names, cc, mcscf, corr, scf, other), each with
BASIS and TESTS; tests: tools/method_tests_<group>.R.
"""
import ast
import importlib
import inspect
import textwrap

BY_FUNCTION = {}          # "module.qualname": Rd text
BY_FUNCTION_BASIS = {}    # "module.qualname": "source" | "prose" (default "source")
BY_NAME = {}              # method name: Rd text
FAMILY = []               # [((class paths or prefixes ending in "."), {name: Rd text}, basis)]
# Automatic summaries that are not usable (cut before a citation, or only a formula):
# these methods take their text from BY_FUNCTION / BY_NAME instead.
AUTO_REJECT = {"get_d1_diagnostic", "get_d2_diagnostic", "contract_ss", "get_j", "get_k",
               "get_fock"}

NAME_BASIS = {}           # method name: basis of its BY_NAME text
for _part in ("names", "cc", "mcscf", "corr", "scf", "other"):
    try:
        _m = importlib.import_module("method_docs_" + _part)
    except ImportError:
        continue
    _basis = getattr(_m, "BASIS", {})
    for _k, _v in getattr(_m, "BY_FUNCTION", {}).items():
        BY_FUNCTION[_k] = _v
        BY_FUNCTION_BASIS[_k] = _basis.get(_k, "source")
    for _k, _v in getattr(_m, "BY_NAME", {}).items():
        BY_NAME[_k] = _v
        NAME_BASIS[_k] = _basis.get(_k, "source")
    _labels = getattr(_m, "FAMILY_LABELS", [None] * len(getattr(_m, "FAMILY", [])))
    for (_paths, _texts), _label in zip(getattr(_m, "FAMILY", []), _labels):
        FAMILY.append((tuple(_paths), dict(_texts), _basis.get(_label, "source")))


def function_key(cls, name, fn):
    f = inspect.unwrap(getattr(fn, "__func__", fn))
    qual = getattr(f, "__qualname__", name)
    if "<locals>" in qual:
        return f"{cls.__module__}.{cls.__qualname__}.{name}"
    return f"{getattr(f, '__module__', '?')}.{qual}"


def _delegate(fn, name):
    """Documented module-level function of the same name that fn calls."""
    f = inspect.unwrap(getattr(fn, "__func__", fn))
    try:
        tree = ast.parse(textwrap.dedent(inspect.getsource(f)))
    except (OSError, TypeError, SyntaxError):
        return None
    g = getattr(f, "__globals__", {})
    for node in ast.walk(tree):
        if not isinstance(node, ast.Call):
            continue
        tgt = None
        if isinstance(node.func, ast.Name) and node.func.id == name:
            tgt = g.get(name)
        elif (isinstance(node.func, ast.Attribute) and node.func.attr == name
              and isinstance(node.func.value, ast.Name) and node.func.value.id != "self"):
            tgt = getattr(g.get(node.func.value.id), name, None)
        if callable(tgt) and tgt is not f and inspect.getdoc(tgt):
            return tgt
    return None


def summary(cls, cls_path, name, fn, summarize):
    key = function_key(cls, name, fn)
    if key in BY_FUNCTION:
        return BY_FUNCTION[key], BY_FUNCTION_BASIS.get(key, "source")
    tgt = _delegate(fn, name) if name not in AUTO_REJECT else None
    if tgt is not None:
        text = summarize(inspect.getdoc(tgt))
        if text:
            return text, "prose"
    for paths, texts, basis in FAMILY:
        if name in texts and any(cls_path == p or (p.endswith(".") and cls_path.startswith(p))
                                 for p in paths):
            return texts[name], basis
    if name in BY_NAME:
        return BY_NAME[name], NAME_BASIS.get(name, "source")
    return "", None
