"""Write the Python code and names in PySCF docstrings in R syntax.

Used by tools/generate_wrappers.py for the help pages:

* code_block(): docstring examples ('>>> ...', '... ...') -> R code with the
  console prompts '> ' and '+ ' (outputs printed by Python are kept);
* code_ref(): a code reference such as 'pyscf.scf.hf.SCF', 'self.DIIS' or
  'mf.kernel()' -> 'scf$hf$SCF', 'x$DIIS', 'mf$kernel()';
* prose(): docstring text with such references in it;
* r_value(): a Python value (a default) written as an R expression.

Names follow RPySCF: the generated wrapper where there is one (gto.M ->
gto_M), otherwise the Python path with '$' (scf.hf.SCF -> scf$hf$SCF;
modules that are not exported as R objects through pyscf_import()).
Python integers become R integers (0L), since PySCF often needs an int.
Statements that cannot be translated mechanically (slicing, 'with',
'%'-formatting of tuples, ...) are listed in OVERRIDES; any other
untranslatable statement is reported in UNTRANSLATED and raises in
generate_wrappers.py, so that the help pages never show Python code.
"""
import ast
import functools
import importlib
import importlib.util
import inspect
import io
import keyword
import pkgutil
import re
import tokenize

import pyscf

# --------------------------------------------------------------------------
# Configuration (set by the generator before any page is written)

WRAPPERS = {}            # 'pyscf.scf.RHF' -> 'scf_RHF'
BY_ID = {}               # id(Python object) -> R wrapper name
BY_NAME = {}             # 'RHF' -> {'pyscf.scf.RHF', ...}
EXPORTED = {"gto", "scf", "lib"}          # R objects of the same name
MODULES = {m.name for m in pkgutil.iter_modules(pyscf.__path__)}
UNTRANSLATED = []        # (page, python statement) not translated
_KEEP = []


@functools.lru_cache(maxsize=None)
def _resolve(path):
    mod, _, attr = path.rpartition(".")
    try:
        return getattr(importlib.import_module(mod), attr)
    except Exception:
        try:
            return importlib.import_module(path)
        except Exception:
            return None


# Python classes used in docstring examples whose R wrapper has another name
# (the wrapper creates the same kind of object for the example's arguments).
EQUIVALENT = {
    "pyscf.scf.hf.SCF": "scf_HF",     # scf.HF(mol): RHF/UHF object, as SCF(mol)
}


@functools.lru_cache(maxsize=None)
def call_wrapper(path):
    """R wrapper to use for a call of 'pyscf.a.b.Name' in an example:
    the same object (wrapper_for), an entry of EQUIVALENT, or else the one
    wrapper with the same name in the same top-level module (fci.direct_spin1.FCI
    -> fci_FCI, grad.hf.RHF -> grad_RHF). A name missing from a module that
    imports fine (a docstring typo such as pbc.format_pseudo) maps to the one
    wrapper of that name in any module; modules that cannot be imported
    (optional packages missing, e.g. geomopt.berny_solver) are left alone."""
    w = wrapper_for(path) or EQUIVALENT.get(path)
    if w:
        return w
    parts = path.split(".")
    if len(parts) < 3:
        return None
    name, top = parts[-1], parts[1]
    cands = sorted(BY_NAME.get(name, ()))
    same = [c for c in cands if c.split(".")[1] == top]
    if len(same) == 1:
        return WRAPPERS[same[0]]
    parent = _resolve(path.rsplit(".", 1)[0])         # module imports, but
    if inspect.ismodule(parent) and not hasattr(parent, name) and len(cands) == 1:
        return WRAPPERS[cands[0]]                     # has no such name: a typo
    return None


@functools.lru_cache(maxsize=None)
def wrapper_for(path):
    """R wrapper for the Python object at 'pyscf.a.b', also when PySCF
    exposes it under another path (dft.gen_grid.Grids = dft.Grids)."""
    if path in WRAPPERS:
        return WRAPPERS[path]
    obj = _resolve(path)
    if obj is None or isinstance(obj, (int, float, str, bool, type(None))) or \
            inspect.ismodule(obj):
        return None
    return BY_ID.get(id(obj))


def configure(wrappers, exported=("gto", "scf", "lib")):
    WRAPPERS.clear()
    WRAPPERS.update(wrappers)
    wrapper_for.cache_clear()
    call_wrapper.cache_clear()
    BY_NAME.clear()
    BY_ID.clear()
    for path in sorted(wrappers, key=lambda p: (p.count("."), p)):
        BY_NAME.setdefault(path.rsplit(".", 1)[1], set()).add(path)
        obj = _resolve(path)
        if obj is not None and not isinstance(obj, (int, float, str, bool)):
            BY_ID.setdefault(id(obj), wrappers[path])
    _KEEP[:] = [_resolve(p) for p in wrappers]     # keep ids valid
    EXPORTED.clear()
    EXPORTED.update(exported)


# --------------------------------------------------------------------------
# Hand translations of statements that the rules below cannot handle.
# Keys are the Python statement (prompts removed, lines joined with '\n').

OVERRIDES = {
    "mo = (mf.mo_coeff[0][:,mf.mo_occ[0]>0], mf.mo_coeff[1][:,mf.mo_occ[1]>0])":
        "mo <- list(mf$mo_coeff[1, , mf$mo_occ[1, ] > 0], "
        "mf$mo_coeff[2, , mf$mo_occ[2, ] > 0])",
    "print('S^2 = %.7f, 2S+1 = %.7f' % mcscf.spin_square(mc))":
        "ss <- mcscf_spin_square(mc)\n"
        "cat(sprintf(\"S^2 = %.7f, 2S+1 = %.7f\\n\", ss[[1]], ss[[2]]))",
    "print('S^2 = %.7f, 2S+1 = %.7f' % mf.spin_square())":
        "ss <- mf$spin_square()\n"
        "cat(sprintf(\"S^2 = %.7f, 2S+1 = %.7f\\n\", ss[[1]], ss[[2]]))",
    "print('S^2 = %.7f, 2S+1 = %.7f' % spin_square(mo, mol.intor('int1e_ovlp_sph')))":
        "ss <- scf_spin_square(mo, mol$intor(\"int1e_ovlp_sph\"))\n"
        "cat(sprintf(\"S^2 = %.7f, 2S+1 = %.7f\\n\", ss[[1]], ss[[2]]))",
    "s = reduce(numpy.dot, (c.T, pmol.intor('int1e_ovlp'), c))":
        "s <- t(c) %*% pmol$intor(\"int1e_ovlp\") %*% c",
    "vnuc_so = reduce(numpy.dot, (c.T, mol.intor('int1e_nuc_sph'), c))":
        "vnuc_so <- t(c) %*% mol$intor(\"int1e_nuc_sph\") %*% c",
    "c = numpy.hstack(mol.symm_orb)":
        "c <- do.call(cbind, mol$symm_orb)",
    "c = scipy.linalg.block_diag(*ctr_coeff)":
        "c <- as.matrix(Matrix::bdiag(ctr_coeff))",
    "natocc = numpy.linalg.eigh(mcscf.make_rdm1(mc), mf.get_ovlp(), type=2)[0]":
        "natocc <- scipy$linalg$eigh(mcscf_make_rdm1(mc), mf$get_ovlp(), type = 2L)[[1]]",
    "abs(s-mol.intor('int1e_ovlp')).max()":
        "max(abs(s - mol$intor(\"int1e_ovlp\")))",
    "for i in range(7):\n    if i > 1:\n        f = adiis.update(f)\n"
    "    dm = mf.make_rdm1(c, occ)\n    f = h + mf.get_veff(mol, dm)\n"
    "    e, c = mf.eig(f, s)\n    print('E_%d = %.12f' % (i, mf.energy_tot(dm, h, mf.get_veff(mol, dm))))":
        "for (i in 0:6) {\n  if (i > 1) {\n    f <- adiis$update(f)\n  }\n"
        "  dm <- mf$make_rdm1(c, occ)\n  f <- h + mf$get_veff(mol, dm)\n"
        "  res <- mf$eig(f, s)\n  e <- res[[1]]\n  c <- res[[2]]\n"
        "  cat(sprintf(\"E_%d = %.12f\\n\", i, mf$energy_tot(dm, h, mf$get_veff(mol, dm))))\n}",
    "for i in range(7):\n    if i > 1:\n        f = adiis.update(f, mf.get_grad(c, occ, f))\n"
    "    dm = mf.make_rdm1(c, occ)\n    f = h + mf.get_veff(mol, dm)\n"
    "    e, c = mf.eig(f, s)\n    print('E_%d = %.12f' % (i, mf.energy_tot(dm, h, mf.get_veff(mol, dm))))":
        "for (i in 0:6) {\n  if (i > 1) {\n    f <- adiis$update(f, mf$get_grad(c, occ, f))\n  }\n"
        "  dm <- mf$make_rdm1(c, occ)\n  f <- h + mf$get_veff(mol, dm)\n"
        "  res <- mf$eig(f, s)\n  e <- res[[1]]\n  c <- res[[2]]\n"
        "  cat(sprintf(\"E_%d = %.12f\\n\", i, mf$energy_tot(dm, h, mf$get_veff(mol, dm))))\n}",
    "def view(h5file, dataname='eri_mo'):\n    with h5py.File(h5file) as f5:\n"
    "        print('dataset %s, shape %s' % (str(f5.keys()), str(f5[dataname].shape)))":
        "view <- function(h5file, dataname = \"eri_mo\") {\n"
        "  f5 <- h5py$File(h5file, \"r\")\n  on.exit(f5$close())\n"
        "  cat(sprintf(\"dataset %s, shape %s\\n\", "
        "paste(reticulate::iterate(f5$keys()), collapse = \", \"), "
        "paste(f5[[dataname]]$shape, collapse = \" x \")))\n}",
    "def view(h5file, dataname='eri_mo'):\n    with h5py.File(h5file, 'r') as f5:\n"
    "        print('dataset %s, shape %s' % (str(f5.keys()), str(f5[dataname].shape)))":
        "view <- function(h5file, dataname = \"eri_mo\") {\n"
        "  f5 <- h5py$File(h5file, \"r\")\n  on.exit(f5$close())\n"
        "  cat(sprintf(\"dataset %s, shape %s\\n\", "
        "paste(reticulate::iterate(f5$keys()), collapse = \", \"), "
        "paste(f5[[dataname]]$shape, collapse = \" x \")))\n}",
    "# Same to mo = sort_mo_by_irrep(mc, mf.mo_coeff, [0, 0, 4, 4, 0, 0, 2, 2])":
        "# Same as mo <- mcscf_sort_mo_by_irrep(mc, mf$mo_coeff, c(0L, 0L, 4L, 4L, 0L, 0L, 2L, 2L))",
    "# Same to mo = sort_mo_by_irrep(mc, mf.mo_coeff, {2: 4, 3: 4, 6: 2, 7: 2})":
        "# Same as mo <- mcscf_sort_mo_by_irrep(mc, mf$mo_coeff, "
        "reticulate::py_dict(c(2L, 3L, 6L, 7L), c(4L, 4L, 2L, 2L)))",
    "strs = (cistring.make_strings(range(2), 1), numpy.asarray([0]))":
        "strs <- list(cistring$make_strings(0:1, 1L), numpy$asarray(list(0L)))",
}

# Code without '>>>' prompts in PySCF docstrings: prompts are added before
# translation (blocks after '.. code:: python' are found automatically).
PROMPTLESS = [
    "with load(erifile) as eri:\n        print(eri.shape)",
    "with load(cderifile) as eri:\n    print(eri.shape)",
]
OVERRIDES.update({
    "with load(erifile) as eri:\n    print(eri.shape)":
        "library(reticulate)\nwith(ao2mo_load(erifile) %as% eri, {\n  print(eri$shape)\n})",
    "with load(cderifile) as eri:\n    print(eri.shape)":
        "library(reticulate)\nwith(df_load(cderifile) %as% eri, {\n  print(eri$shape)\n})",
})
# Exact replacements in docstring prose (Python with a typo in PySCF itself)
DOC_REPLACE = {
    "mf = mm_charge(scf.RHF(mol).x2c()), [(0.5,0.6,0.8)], [-0.5]).":
        "mf <- qmmm_mm_charge(scf_RHF(mol)$x2c(), list(c(0.5, 0.6, 0.8)), list(-0.5)).",
}


def _prompt_block(lines):
    """Python code lines (common indentation) -> the same with '>>> ' and
    '... ' prompts, or None if they do not parse."""
    ind = min(len(l) - len(l.lstrip()) for l in lines if l.strip())
    body = [l[ind:] for l in lines]
    try:
        tree = ast.parse("\n".join(body))
    except SyntaxError:
        return None
    starts = {n.lineno - 1 for n in tree.body}
    return [" " * ind + (">>> " if k in starts else "... ") + l if l.strip() else l
            for k, l in enumerate(body)]


def add_prompts(doc):
    """Give prompt-less example code in a docstring the '>>>' prompts."""
    for old, new in DOC_REPLACE.items():
        doc = doc.replace(old, "\x00" + new)        # \x00: R text, leave as is
    for snip in PROMPTLESS:
        if snip in doc:
            lines = snip.split("\n")
            lead = re.search(r"(?m)^([ \t]*)" + re.escape(lines[0]), doc).group(1)
            block = [lead + lines[0]] + lines[1:]
            new = _prompt_block(block)
            if new:
                doc = doc.replace(lead + snip, "\n".join(new))
    lines = doc.split("\n")
    out, i = [], 0
    while i < len(lines):
        if re.match(r"^\s*\.\. code(-block)?::\s*python\s*$", lines[i]):
            base = len(lines[i]) - len(lines[i].lstrip())
            j = i + 1
            while j < len(lines) and not lines[j].strip():
                j += 1
            k = j
            while k < len(lines) and (not lines[k].strip() or
                                      len(lines[k]) - len(lines[k].lstrip()) > base):
                k += 1
            block = lines[j:k]
            while block and not block[-1].strip():
                block.pop()
            new = _prompt_block(block) if block else None
            if new:
                out += new + [""] * (k - j - len(block))
                i = k
                continue
        out.append(lines[i])
        i += 1
    return "\n".join(out)


# Python builtins and NumPy names with a direct R counterpart
R_BUILTINS = {"print": "print", "abs": "abs", "len": "length", "str": "as.character",
              "sum": "sum", "max": "max", "min": "min", "list": "list",
              "float": "as.numeric", "int": "as.integer", "sorted": "sort"}
FILE_EXT = {"h5", "chk", "py", "npy", "npz", "txt", "dat", "molden", "fchk", "xyz",
            "cube", "json", "pdf", "png", "log", "out", "pot", "inp", "gbs", "nw",
            "fcidump", "pdb", "sdf", "csv", "html", "org", "com", "cfg"}
NOT_ROOTS = {"e", "i", "etc", "vs", "al", "g", "eq", "Fig", "fig", "Eq", "ref", "Ref",
             "www", "http", "https", "J", "Phys", "Chem", "Rev", "Lett", "Comput"}
VAR_ROOTS = {"self", "mol", "mf", "mc", "cell", "kmf", "mycc", "myci", "mymp", "mytd",
             "td", "mf1", "mf2", "mol1", "mol2", "pmol", "grids", "cisolver",
             "fcisolver", "casscf", "mcscf_obj", "mydf", "with_df", "myadc", "mygw",
             "mf_grad", "g", "hess", "obj", "envs", "kpts", "mo", "dm", "kmf"}


def r_name_ok(n):
    return bool(re.match(r"^([A-Za-z]|[.][A-Za-z._])[A-Za-z0-9._]*$", n)) and \
        n not in {"if", "else", "repeat", "while", "function", "for", "next",
                  "break", "TRUE", "FALSE", "NULL", "Inf", "NaN", "NA", "in"}


def q(n):
    """An R name, backquoted when needed ('_atm' -> `_atm`)."""
    return n if r_name_ok(n) else f"`{n}`"


def r_string(s):
    s = s.replace("\\", "\\\\").replace('"', '\\"').replace("\t", "\\t")
    return f'"{s}"'


def r_number(v):
    if isinstance(v, bool):
        return "TRUE" if v else "FALSE"
    if isinstance(v, int):
        return f"{v}L"
    if isinstance(v, complex):
        return f"complex(real = {v.real!r}, imaginary = {v.imag!r})"
    r = repr(v)
    return {"inf": "Inf", "-inf": "-Inf", "nan": "NaN"}.get(r, r)


def r_value(v, maxlen=60):
    """A Python default value in R syntax, or None if it has no R literal."""
    if v is None:
        return "NULL"
    if type(v).__module__ == "numpy" and hasattr(v, "item") and getattr(v, "ndim", 1) == 0:
        v = v.item()                 # NumPy scalar (np.float64(1.5) -> 1.5)
    if isinstance(v, (bool, int, float, complex)):
        return r_number(v)
    if isinstance(v, str):
        return r_string(v)
    if isinstance(v, (tuple, list)):
        if not v:
            return "list()"
        items = [r_value(x) for x in v]
        if None in items:
            return None
        simple = all(isinstance(x, (int, float, str)) and not isinstance(x, bool)
                     for x in v) and len({type(x) for x in v}) == 1 and len(v) > 1
        out = ("c(" if simple else "list(") + ", ".join(items) + ")"
        return out if len(out) <= maxlen else None
    if isinstance(v, dict):
        if not v:
            return "list()"
        if all(isinstance(k, str) for k in v):
            items = [f"{q(k)} = {r_value(x)}" for k, x in v.items()]
            if any(i.endswith(" = None") for i in items):
                return None
            out = "list(" + ", ".join(items) + ")"
            return out if len(out) <= maxlen else None
        return None
    return None


# --------------------------------------------------------------------------
# Names

@functools.lru_cache(maxsize=None)
def _is_module(path):
    """True if 'pyscf.a.b' is a module (found without running it, so that
    modules needing optional packages, e.g. geomopt.berny_solver, count)."""
    try:
        return importlib.util.find_spec(path) is not None
    except Exception:
        return False


def module_path(parts):
    """['scf', 'hf', 'SCF'] (below pyscf) -> R expression."""
    w = call_wrapper("pyscf." + ".".join(parts))
    if w:
        return w
    root = parts[0]
    if root in EXPORTED or len(parts) == 1 and root in ("lib",):
        return "$".join(q(p) for p in parts)
    # longest module prefix -> pyscf_import("prefix")$rest
    for k in range(len(parts), 0, -1):
        mod = ".".join(parts[:k])
        if _is_module("pyscf." + mod):
            rest = parts[k:]
            head = f'pyscf_import("{mod}")'
            return head + "".join("$" + q(p) for p in rest)
    return "$".join(q(p) for p in parts)


def ref_path(parts):
    """Like module_path, for names in prose: 'dft$gen_grid$Grids' rather
    than 'pyscf_import("dft.gen_grid")$Grids'."""
    w = wrapper_for("pyscf." + ".".join(parts))
    if w:
        return w
    return "$".join(q(p) for p in parts)


class Untranslatable(Exception):
    pass


# --------------------------------------------------------------------------
# Expressions

NUMPY_METHODS = {"max": "max", "min": "min", "sum": "sum", "conj": "Conj",
                 "ravel": "as.vector", "flatten": "as.vector", "diagonal": "diag",
                 "copy": "", "real": "Re", "imag": "Im"}


class Emitter:
    def __init__(self, page_module="pyscf", ref=False):
        self.page_module = page_module
        self.ref = ref                 # names in prose: no pyscf_import()
        self.aliases = {}              # name -> R expression (imports)
        self.modalias = {}             # name -> 'fci.cistring' (imported module)
        self.locals = set()            # names assigned in the example
        self.need_numpy = False

    # -- names
    def name(self, n):
        if n in self.modalias:
            return q(n)
        if n in self.aliases:
            return self.aliases[n]
        if n in ("numpy", "np") and n not in self.locals:
            self.need_numpy = True
            return "numpy"
        if n in self.locals or self.ref:
            return "x" if n == "self" else q(n)
        if n == "self":
            return "x"
        if n in ("True", "False", "None"):
            return {"True": "TRUE", "False": "FALSE", "None": "NULL"}[n]
        if n in R_BUILTINS:
            return R_BUILTINS[n]
        if n in EXPORTED or n == "pyscf":
            return n
        if n in MODULES:
            return f'pyscf_import("{n}")'
        # a name of the documented module (NEVPT, PCM, ...)
        mod = self.page_module
        try:
            m = importlib.import_module(mod)
        except Exception:
            m = None
        if m is not None and hasattr(m, n):
            w = wrapper_for(f"{mod}.{n}")
            if w:
                return w
            return f'pyscf_import("{mod.replace("pyscf.", "", 1)}")${q(n)}' \
                if mod != "pyscf" else f"pyscf${q(n)}"
        paths = BY_NAME.get(n)
        if paths:
            top = [x for x in paths if x.count(".") == 1]
            ids = {id(_resolve(x)) for x in paths}
            if len(top) == 1 or len(ids) == 1:
                return WRAPPERS[top[0] if top else sorted(paths)[0]]
        return q(n)

    def chain(self, node):
        """Attribute chain rooted in a module name -> parts below pyscf, or None."""
        parts = []
        while isinstance(node, ast.Attribute):
            parts.append(node.attr)
            node = node.value
        if not isinstance(node, ast.Name):
            return None
        root = node.id
        parts.reverse()
        if root in self.modalias:
            return self.modalias[root].split(".") + parts
        if root in ("numpy", "np") and root not in self.locals and root not in self.aliases:
            return ["numpy"] + parts
        if root in self.locals:
            return None
        if root == "pyscf":
            return parts or None
        if root in MODULES and root not in self.aliases:
            return [root] + parts
        if root in self.aliases and self.aliases[root].startswith("pyscf_import("):
            mod = re.match(r'pyscf_import\("([^"]+)"\)', self.aliases[root]).group(1)
            return mod.split(".") + parts
        return None

    def expr(self, node):
        m = getattr(self, "e_" + type(node).__name__, None)
        if m is None:
            raise Untranslatable(type(node).__name__)
        return m(node)

    def e_Constant(self, node):
        v = node.value
        if v is None or isinstance(v, bool):
            return {None: "NULL", True: "TRUE", False: "FALSE"}[v]
        if isinstance(v, str):
            return r_string(v)
        if isinstance(v, (int, float, complex)):
            return r_number(v)
        if v is Ellipsis:
            return "..."
        raise Untranslatable("constant")

    def e_Name(self, node):
        return self.name(node.id)

    def e_Attribute(self, node):
        parts = self.chain(node)
        if parts is not None:
            if parts[0] == "numpy":
                self.need_numpy = True
                return "numpy" + "".join("$" + q(x) for x in parts[1:])
            root = self._root(node)
            if root in self.modalias:
                w = (wrapper_for if self.ref else call_wrapper)("pyscf." + ".".join(parts))
                n = len(self.modalias[root].split("."))
                return w or q(root) + "".join("$" + q(x) for x in parts[n:])
            return ref_path(parts) if self.ref else module_path(parts)
        if node.attr == "T":
            return f"t({self.expr(node.value)})"
        if node.attr == "shape":
            return f"dim({self.expr(node.value)})"
        if node.attr in ("real", "imag"):
            return f"{NUMPY_METHODS[node.attr]}({self.expr(node.value)})"
        return f"{self.expr(node.value)}${q(node.attr)}"

    @staticmethod
    def _root(node):
        while isinstance(node, ast.Attribute):
            node = node.value
        return node.id if isinstance(node, ast.Name) else None

    @staticmethod
    def _num(node):
        """A numeric constant (or -constant) as plain R number, else None."""
        neg = False
        if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
            neg, node = True, node.operand
        if isinstance(node, ast.Constant) and isinstance(node.value, (int, float)) \
                and not isinstance(node.value, bool):
            return ("-" if neg else "") + repr(node.value)
        return None

    def numpy_call(self, fn, node):
        """Common NumPy calls in base R, or None."""
        a = node.args
        if node.keywords:
            return None
        if fn == "dot" and len(a) == 2:
            return f"{self.expr(a[0])} %*% {self.expr(a[1])}"
        if fn in ("eye", "identity") and len(a) == 1:
            n = self._num(a[0])
            return f"diag({n or self.expr(a[0])})"
        if fn == "random.random" and len(a) == 1:
            if isinstance(a[0], ast.Tuple) and len(a[0].elts) == 2:
                r, c = (self._num(e) or self.expr(e) for e in a[0].elts)
                return f"matrix(runif({r} * {c}), {r}, {c})"
            return f"runif({self._num(a[0]) or self.expr(a[0])})"
        if fn in ("array", "asarray") and len(a) == 1 and isinstance(a[0], ast.ListComp):
            return f"do.call(rbind, {self.expr(a[0])})"
        if fn in ("array", "asarray") and len(a) == 1 and isinstance(a[0], (ast.List, ast.Tuple)):
            rows = a[0].elts
            if rows and all(isinstance(r, (ast.List, ast.Tuple)) for r in rows):
                cells = [[self._num(e) for e in r.elts] for r in rows]
                if all(x is not None for r in cells for x in r):
                    return "rbind(" + ", ".join(
                        "c(" + ", ".join(r) + ")" for r in cells) + ")"
        return None

    def args(self, node):
        out = []
        star = None
        for a in node.args:
            if isinstance(a, ast.Starred):
                star = self.expr(a.value)
            else:
                out.append(self.expr(a))
        if self.ref and (star is not None or any(k.arg is None for k in node.keywords)):
            out.append("...")
            star = None
        for k in node.keywords:
            if k.arg is None:
                if self.ref:
                    continue
                raise Untranslatable("**kwargs")
            out.append(f"{q(k.arg)} = {self.expr(k.value)}")
        return out, star

    def e_Call(self, node):
        f = node.func
        # numpy-style methods of results converted to R
        if isinstance(f, ast.Attribute) and self.chain(f) is None:
            if f.attr == "dot" and len(node.args) == 1 and not node.keywords:
                return f"{self.expr(f.value)} %*% {self.expr(node.args[0])}"
            if f.attr in NUMPY_METHODS and not node.args and not node.keywords \
                    and not (isinstance(f.value, ast.Name) and f.value.id in self.aliases):
                fn = NUMPY_METHODS[f.attr]
                inner = self.expr(f.value)
                return f"{fn}({inner})" if fn else inner
        if isinstance(f, ast.Name) and f.id == "range" and f.id not in self.locals:
            a = node.args
            if all(isinstance(x, ast.Constant) and isinstance(x.value, int) for x in a):
                lo, hi = (0, a[0].value) if len(a) == 1 else (a[0].value, a[1].value)
                return f"{lo}:{hi - 1}" if len(a) <= 2 else Untranslatable("range")
            if len(a) == 1:
                return f"seq_len({self.expr(a[0])}) - 1L"
            raise Untranslatable("range")
        if isinstance(f, ast.Name) and f.id == "print" and f.id not in self.locals \
                and len(node.args) == 1 and self._is_str(node.args[0]):
            return f'cat({self.expr(node.args[0])}, "\\n", sep = "")'
        if isinstance(f, ast.Attribute):
            parts = self.chain(f)
            if parts is not None and parts[0] == "numpy":
                r = self.numpy_call(".".join(parts[1:]), node)
                if r is not None:
                    return r
                self.need_numpy = True
                fn = "numpy" + "".join("$" + q(p) for p in parts[1:])
            else:
                fn = self.expr(f)
        else:
            fn = self.expr(f)
        args, star = self.args(node)
        if star is not None:
            return f"do.call({fn}, c(list({', '.join(args)}), {star}))"
        return f"{fn}({', '.join(args)})"

    def _is_str(self, node):
        return (isinstance(node, ast.Constant) and isinstance(node.value, str)) or \
            (isinstance(node, ast.BinOp) and isinstance(node.op, ast.Mod)
             and self._is_str(node.left))

    def seq(self, elts, force_list=False):
        items = [self.expr(e) for e in elts]
        consts = [e for e in elts if isinstance(e, ast.Constant) or
                  (isinstance(e, ast.UnaryOp) and isinstance(e.operand, ast.Constant))]
        kinds = {type(e.value if isinstance(e, ast.Constant) else e.operand.value)
                 for e in consts}
        if not force_list and len(elts) > 1 and len(consts) == len(elts) and \
                len(kinds) == 1 and kinds <= {int, float, str}:
            return "c(" + ", ".join(items) + ")"
        return "list(" + ", ".join(items) + ")"

    def e_ListComp(self, node):
        if len(node.generators) != 1 or node.generators[0].ifs or \
                not isinstance(node.generators[0].target, ast.Name):
            raise Untranslatable("comprehension")
        g = node.generators[0]
        var = g.target.id
        self.locals.add(var)
        return f"lapply({self.expr(g.iter)}, function({q(var)}) {self.expr(node.elt)})"

    def e_Tuple(self, node):
        return self.seq(node.elts)

    def e_List(self, node):
        return self.seq(node.elts)

    def e_Dict(self, node):
        if all(isinstance(k, ast.Constant) and isinstance(k.value, str) for k in node.keys):
            return "list(" + ", ".join(f"{q(k.value)} = {self.expr(v)}"
                                       for k, v in zip(node.keys, node.values)) + ")"
        if all(isinstance(k, ast.Constant) and isinstance(k.value, int) for k in node.keys):
            return ("reticulate::py_dict(c(" + ", ".join(self.expr(k) for k in node.keys)
                    + "), list(" + ", ".join(self.expr(v) for v in node.values) + "))")
        raise Untranslatable("dict")

    OPS = {ast.Add: "+", ast.Sub: "-", ast.Mult: "*", ast.Div: "/", ast.Pow: "^",
           ast.MatMult: "%*%", ast.FloorDiv: "%/%"}

    def e_BinOp(self, node):
        if isinstance(node.op, ast.Mod) and self._is_str(node.left):
            fmt = self.expr(node.left)
            if isinstance(node.right, ast.Tuple):
                return f"sprintf({fmt}, {', '.join(self.expr(e) for e in node.right.elts)})"
            return f"sprintf({fmt}, {self.expr(node.right)})"
        op = self.OPS.get(type(node.op))
        if op is None:
            raise Untranslatable("operator")
        def side(n):
            s = self._num(n) if isinstance(n, ast.Constant) else None
            s = s or self.expr(n)
            return f"({s})" if isinstance(n, ast.BinOp) else s
        return f"{side(node.left)} {op} {side(node.right)}"

    def e_UnaryOp(self, node):
        if isinstance(node.op, ast.USub):
            return "-" + self.expr(node.operand)
        if isinstance(node.op, ast.Not):
            return "!" + self.expr(node.operand)
        raise Untranslatable("unary")

    CMP = {ast.Gt: ">", ast.Lt: "<", ast.GtE: ">=", ast.LtE: "<=", ast.Eq: "==",
           ast.NotEq: "!="}

    def e_Compare(self, node):
        if len(node.ops) != 1 or type(node.ops[0]) not in self.CMP:
            raise Untranslatable("compare")
        return f"{self.expr(node.left)} {self.CMP[type(node.ops[0])]} " \
               f"{self.expr(node.comparators[0])}"

    def e_Subscript(self, node):
        idx = node.slice
        if isinstance(idx, ast.Constant) and isinstance(idx.value, int):
            return f"{self.expr(node.value)}[[{idx.value + 1}]]"
        if isinstance(idx, ast.Constant) and isinstance(idx.value, str):
            return f"{self.expr(node.value)}[[{r_string(idx.value)}]]"
        if isinstance(idx, ast.Name):
            return f"{self.expr(node.value)}[[{self.expr(idx)}]]"
        raise Untranslatable("subscript")

    # -- statements
    def target(self, t):
        if isinstance(t, ast.Name):
            self.locals.add(t.id)
            return q(t.id)
        if isinstance(t, ast.Attribute):
            return f"{self.expr(t.value)}${q(t.attr)}"
        if isinstance(t, ast.Subscript):
            return self.expr(t)
        raise Untranslatable("target")

    def stmt(self, node, ind=""):
        if isinstance(node, ast.ImportFrom):
            return self.import_from(node)
        if isinstance(node, ast.Import):
            out = []
            for a in node.names:
                name = a.asname or a.name.split(".")[0]
                if name == "pyscf":
                    out.append("library(RPySCF)")
                    continue
                self.aliases[name] = name
                self.locals.add(name)
                out.append(f'{q(name)} <- reticulate::import("{a.name.split(".")[0]}")')
            return out
        if isinstance(node, ast.Expr):
            return [ind + self.expr(node.value)]
        if isinstance(node, ast.Assign):
            if len(node.targets) != 1:
                raise Untranslatable("assign")
            t = node.targets[0]
            value = node.value
            if isinstance(t, ast.Tuple):
                rhs = self.expr(value)
                tmp = "res" if "res" not in self.locals else "res_"
                out = [f"{ind}{tmp} <- {rhs}"]
                for i, e in enumerate(t.elts):
                    out.append(f"{ind}{self.target(e)} <- {tmp}[[{i + 1}]]")
                return out
            # attribute assignment converts whole numbers itself
            if isinstance(t, ast.Attribute) and isinstance(value, ast.Constant) \
                    and isinstance(value.value, int) and not isinstance(value.value, bool):
                rhs = str(value.value)
            else:
                rhs = self.expr(value)
            return [f"{ind}{self.target(t)} <- {rhs}"]
        if isinstance(node, ast.AugAssign):
            op = self.OPS.get(type(node.op))
            tg = self.target(node.target)
            return [f"{ind}{tg} <- {tg} {op} {self.expr(node.value)}"]
        if isinstance(node, ast.For) and isinstance(node.target, ast.Name) and not node.orelse:
            it = self.expr(node.iter)
            self.locals.add(node.target.id)
            body = [l for s in node.body for l in self.stmt(s, ind + "  ")]
            return [f"{ind}for ({q(node.target.id)} in {it}) {{"] + body + [ind + "}"]
        if isinstance(node, ast.If) and not node.orelse:
            body = [l for s in node.body for l in self.stmt(s, ind + "  ")]
            return [f"{ind}if ({self.expr(node.test)}) {{"] + body + [ind + "}"]
        if isinstance(node, ast.FunctionDef):
            self.locals.add(node.name)
            a = node.args
            names = [x.arg for x in a.args]
            self.locals.update(names)
            defaults = [None] * (len(names) - len(a.defaults)) + [self.expr(d) for d in a.defaults]
            formals = ", ".join(n if d is None else f"{n} = {d}" for n, d in zip(names, defaults))
            body = [l for s in node.body for l in self.stmt(s, ind + "  ")]
            return [f"{ind}{q(node.name)} <- function({formals}) {{"] + body + [ind + "}"]
        raise Untranslatable(type(node).__name__)

    def import_from(self, node):
        mod = node.module or ""
        out = []
        for a in node.names:
            name = a.asname or a.name
            if mod == "pyscf":
                if a.name in EXPORTED:
                    continue
                path = a.name
            elif mod.startswith("pyscf."):
                path = mod[6:] + "." + a.name
            else:
                self.aliases[name] = name
                self.locals.add(name)
                out.append(f'{q(name)} <- reticulate::import("{mod}")${q(a.name)}')
                continue
            if _is_module("pyscf." + path):
                if name in EXPORTED or name == "pyscf":   # would mask gto, scf, lib
                    self.aliases[name] = f'pyscf_import("{path}")'
                    continue
                self.modalias[name] = path
                out.append(("PLACEHOLDER", name, path))
            else:
                full = "pyscf." + path
                self.aliases[name] = WRAPPERS.get(full) or module_path(path.split("."))
        return ["library(RPySCF)"] + out if mod == "pyscf" else (out or ["library(RPySCF)"])


# --------------------------------------------------------------------------
# Comments, code blocks

def _split_comment(src):
    """('code', '# comment') for one Python line; comment may be ''."""
    try:
        toks = list(tokenize.generate_tokens(io.StringIO(src).readline))
    except (tokenize.TokenError, IndentationError, SyntaxError):
        return src, ""
    for t in toks:
        if t.type == tokenize.COMMENT:
            col = t.start[1]
            return src[:col].rstrip(), src[col:]
    return src, ""


def translate(src, page="", page_module="pyscf", em=None):
    """One Python statement (several lines possible) -> list of R lines."""
    em = em or Emitter(page_module)
    key = src.strip("\n")
    if key in OVERRIDES:
        out = OVERRIDES[key].split("\n")
        for l in out:            # names assigned by the hand translation
            m = re.match(r"^\s*([A-Za-z_][\w.]*) <- ", l)
            if m:
                em.locals.add(m.group(1))
        return out
    lines = src.split("\n")
    comment = ""
    if len(lines) == 1:
        code, comment = _split_comment(src)
        if not code.strip():
            return [prose(comment, page_module)]
    else:
        code = src
    try:
        tree = ast.parse(code)
    except SyntaxError:
        UNTRANSLATED.append((page, src))
        return None
    try:
        out = []
        for node in tree.body:
            out += em.stmt(node)
    except Untranslatable:
        UNTRANSLATED.append((page, src))
        return None
    if comment:
        out[-1] = out[-1] + "  " + prose(comment, page_module)
    return out


def _numpy_line(out):
    return any(isinstance(l, str) and re.search(r"\bnumpy\$", l) for l in out)


def _parses(src):
    try:
        ast.parse(src)
        return True
    except SyntaxError:
        return False


def wrap_r(line, width=76):
    """Break a long R line after commas (outside strings), indenting the
    continuation lines by the bracket depth."""
    if len(line) <= width or "\n" in line:
        return [line]
    out, cur, depth, instr, esc = [], "", 0, None, False
    base = len(line) - len(line.lstrip())
    breaks = []                 # positions after ', ' at depth >= 1
    for k, ch in enumerate(line):
        if instr:
            if esc:
                esc = False
            elif ch == "\\":
                esc = True
            elif ch == instr:
                instr = None
            continue
        if ch in "\"'`":
            instr = ch
        elif ch in "([{":
            depth += 1
        elif ch in ")]}":
            depth -= 1
        elif ch == "#":
            break
        elif ch == "," and depth >= 1 and line[k + 1:k + 2] == " ":
            breaks.append(k + 1)
    if not breaks:
        return [line]
    pieces, start, last = [], 0, 0
    for b in breaks:
        if b - start > width and last > start:
            pieces.append(line[start:last].rstrip())
            start = last
        last = b
    pieces.append(line[start:].rstrip())
    return [pieces[0]] + [" " * (base + 4) + p.strip() for p in pieces[1:]]


def code_block(doc, page="", page_module="pyscf"):
    """A docstring with '>>>' examples -> the same text with the examples in
    R ('> ' and '+ ' prompts). Output lines printed by Python are kept as
    they are. Returns (text, ok)."""
    lines = add_prompts(doc).split("\n")
    items, i, ok = [], 0, True       # str | ("CODE", indent, line) | ("IMPORT", name, path)
    em = Emitter(page_module)
    numpy_done = in_output = False
    while i < len(lines):
        line = lines[i]
        m = re.match(r"^(\s*)>>>(?: (.*)|$)", line)
        if not m:
            if not line.strip():
                in_output = False
            if "\x00" in line:
                a, b = line.split("\x00", 1)
                items.append(prose(a, page_module) + b)
            else:
                items.append(line if in_output else prose(line, page_module))
            i += 1
            continue
        ind = m.group(1)
        stmt = [m.group(2) or ""]
        i += 1
        while i < len(lines):
            c = re.match(r"^\s*\.\.\.(?: (.*)|$)", lines[i])
            if not c:
                break
            stmt.append(c.group(1) or "")
            i += 1
        # some docstrings continue a statement without the '...' prompt
        j = i
        while j < len(lines) and j - i < 20 and not _parses("\n".join(stmt)) and \
                not re.match(r"^\s*>>>", lines[j]):
            stmt.append(lines[j].strip())
            j += 1
            if _parses("\n".join(stmt)):
                i = j
                break
        in_output = True
        src = "\n".join(stmt).rstrip()
        if not src.strip():
            items.append(ind + ">")
            continue
        r = translate(src, page, page_module, em)
        if r is None:
            ok = False
            r = ["# (untranslated) " + l for l in stmt]
        if not numpy_done and "numpy" not in em.aliases and \
                any(isinstance(x, str) and re.search(r"\bnumpy\$", x) for x in r):
            items.append(("CODE", ind, 'numpy <- reticulate::import("numpy")'))
            numpy_done = True
        for x in r:
            if isinstance(x, tuple):
                items.append(("IMPORT", ind, x[1], x[2]))
            else:
                for l in x.split("\n"):
                    items.extend(("CODE", ind, w) for w in wrap_r(l))
    code_text = "\n".join(x[2] for x in items if isinstance(x, tuple) and x[0] == "CODE")
    out, buf = [], ""
    for x in items:
        if isinstance(x, str):
            out.append(x)
            buf = ""
            continue
        if x[0] == "IMPORT":
            _, ind, name, path = x
            if re.search(rf"(?<![\w$]){re.escape(name)}\$", code_text):
                out.append(f'{ind}> {name} <- pyscf_import("{path}")')
            continue
        _, ind, code = x
        out.append(f"{ind}{'+ ' if buf else '> '}{code}".rstrip())
        buf += code + "\n"
        if not _incomplete(buf):
            buf = ""
    return "\n".join(out), ok


def _incomplete(src):
    depth, instr, esc = 0, None, False
    for ch in src:
        if instr:
            if esc:
                esc = False
            elif ch == "\\":
                esc = True
            elif ch == instr:
                instr = None
            continue
        if ch == "#":
            break
        if ch in "\"'`":
            instr = ch
        elif ch in "([{":
            depth += 1
        elif ch in ")]}":
            depth -= 1
    stripped = src.rstrip()
    return instr is not None or depth > 0 or stripped.endswith(("<-", ",", "+", "%*%"))


# --------------------------------------------------------------------------
# References in prose

def code_ref(s, page_module="pyscf"):
    """A code reference ('pyscf.scf.hf.SCF', 'self.DIIS', 'mf.kernel()',
    'None') in R syntax."""
    t = s.strip()
    if KWARGS_RE.fullmatch(t):          # **kwargs, *args, **newton_kwargs
        return "..."
    if t in ("None", "True", "False"):
        return {"None": "NULL", "True": "TRUE", "False": "FALSE"}[t]
    try:
        tree = ast.parse(t, mode="eval")
    except SyntaxError:
        return _dotted(t)
    if not any(isinstance(n, (ast.Attribute, ast.Call)) or
               (isinstance(n, ast.Constant) and
                (n.value is None or n.value is True or n.value is False))
               for n in ast.walk(tree)):
        return s                     # a plain name, number or string: unchanged
    em = Emitter(page_module, ref=True)
    try:
        return em.expr(tree.body)
    except Untranslatable:
        return _dotted(t)


def _dotted(t):
    """Fallback: a.b.c -> a$b$c for identifier chains in t."""
    def rep(m):
        parts = m.group(0).split(".")
        if parts[0] == "pyscf" and len(parts) > 1:
            parts = parts[1:]
        if parts[0] == "self":
            parts[0] = "x"
        return ref_path(parts) if parts[0] in MODULES else "$".join(q(p) for p in parts)
    return re.sub(r"(?<![\w.$])[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)+", rep, t)


DOTTED_RE = re.compile(r"(?<![\w.$/@\\-])([A-Za-z_]\w*)((?:\.[A-Za-z_]\w*)+)(\((?:[^()]*)\))?")


LISTCOMP_RE = re.compile(r"\[[^\[\]]+ for [A-Za-z_]\w* in [^\[\]]+\]")
KWARGS_RE = re.compile(r"(?<![\w*])\*{1,2}(?:\w*_)?(?:kwargs|args)\b")
EMPTY_LIST_RE = re.compile(r"(?<![\w\])\[])\[\](?![\w\[(])")
POWER_RE = re.compile(r"([\w)])\*\*([\w(])")
VALUE_RE = re.compile(r"(?<![\w.$'\"`])(None|True|False)(?![\w'\"`])(?! of\b)")


@functools.lru_cache(maxsize=None)
def _submodule(root, page_module):
    """'diis' on a page of pyscf.scf -> 'scf.diis'; 'radi' -> 'dft.radi'
    (a submodule of the page's module or of a main PySCF module), else None."""
    tops = page_module.split(".")[1:2] + ["dft", "scf", "gto", "lib", "mcscf", "fci",
                                           "cc", "grad", "tdscf", "ao2mo", "symm"]
    for top in tops:
        path = f"pyscf.{top}.{root}"
        if _is_module(path):
            return path[6:]
    return None


@functools.lru_cache(maxsize=None)
def _is_class_name(root):
    """PySCF class names used in prose (Mole.basis, SCF.kernel)."""
    if not root[:1].isupper():
        return False
    for mod in ("gto", "scf", "dft", "mcscf", "cc", "ci", "fci", "tdscf", "pbc.gto"):
        try:
            if inspect.isclass(getattr(importlib.import_module("pyscf." + mod), root, None)):
                return True
        except Exception:
            pass
    return False


def prose(text, page_module="pyscf"):
    """Docstring text with the Python references in it in R syntax, and the
    Python values None, True and False written as NULL, TRUE and FALSE."""
    def rep(m):
        root, rest, call = m.group(1), m.group(2), m.group(3)
        parts = rest[1:].split(".")
        if root in NOT_ROOTS or parts[0] in FILE_EXT or parts[-1] in FILE_EXT:
            return m.group(0)
        if root[0].isdigit():
            return m.group(0)
        if root in VAR_ROOTS:
            return code_ref(m.group(0), page_module)
        sub = _submodule(root, page_module) if root not in MODULES else None
        if sub and call is None:
            return ref_path(sub.split(".") + parts)
        if parts == ["T"]:
            return f"t({root})"
        if not (root in MODULES or root in VAR_ROOTS or root in ("pyscf", "numpy")
                or call is not None or _is_class_name(root)):
            return m.group(0)
        return code_ref(m.group(0), page_module)
    whole = text.strip()
    if whole and ("(" in whole or "." in whole):
        try:
            tree = ast.parse(whole, mode="eval")
        except SyntaxError:
            tree = None
        if tree is not None and isinstance(tree.body, ast.Call):
            lead = text[:len(text) - len(text.lstrip())]
            return lead + code_ref(whole, page_module)
    # list comprehensions inside a sentence: [f(i) for i in range(n)]
    def comp(m):
        try:
            ast.parse(m.group(0), mode="eval")
        except SyntaxError:
            return m.group(0)
        return code_ref(m.group(0), page_module)
    text = LISTCOMP_RE.sub(comp, text)
    text = DOTTED_RE.sub(rep, text)
    # Python's **kwargs / *args -> R's ..., and the power operator a**b -> a^b
    text = KWARGS_RE.sub("'...'", text)
    text = POWER_RE.sub(r"\1^\2", text)
    text = EMPTY_LIST_RE.sub("list()", text)        # Python [] -> R list()
    return VALUE_RE.sub(lambda m: {"None": "NULL", "True": "TRUE", "False": "FALSE"}[m.group(1)],
                        text)
