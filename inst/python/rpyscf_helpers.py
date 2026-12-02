"""Introspection helpers for the RPySCF method-call conversion layer.

Used from R (R/methods.R) to decide which arguments of a PySCF method
expect an int. Results are cached per underlying function.
"""
import inspect
import re

_cache = {}


def _int_in_doc(doc, name):
    """True if the docstring declares `name : int` (or `name (int) : ...`)."""
    pat = r"^\s*%s\s*(?:\(\s*int(?:eger)?\b[^)]*\)|:\s*int(?:eger)?\b)" % re.escape(name)
    return re.search(pat, doc, re.M) is not None


def method_info(m):
    """Argument information of a callable (bound methods: without self).

    Returns a dict with
      positional : names of positional parameters, in order
      params     : all named parameters
      required   : named parameters without a default
      ints       : parameters that expect an int (int default, or the
                   docstring declares the type int)
      kwargs     : True if the callable accepts **kwargs
    """
    key = getattr(m, "__func__", m)
    try:
        return _cache[key]
    except (KeyError, TypeError):
        pass
    try:
        params = list(inspect.signature(m).parameters.values())
    except (TypeError, ValueError):
        params = []
    doc = inspect.getdoc(m) or ""
    named = [p for p in params if p.kind not in (p.VAR_POSITIONAL, p.VAR_KEYWORD)]
    ints = []
    for p in named:
        d = p.default
        if (isinstance(d, int) and not isinstance(d, bool)) or _int_in_doc(doc, p.name):
            ints.append(p.name)
    info = {
        "positional": [p.name for p in params
                       if p.kind in (p.POSITIONAL_ONLY, p.POSITIONAL_OR_KEYWORD)],
        "params": [p.name for p in named],
        "required": [p.name for p in named if p.default is p.empty],
        "none_default": [p.name for p in named if p.default is None],
        "ints": ints,
        "kwargs": any(p.kind == p.VAR_KEYWORD for p in params),
    }
    try:
        _cache[key] = info
    except TypeError:
        pass
    return info


def method_summary(m):
    """(qualified name, signature text, first docstring line) of a callable."""
    f = getattr(m, "__func__", m)
    qual = getattr(f, "__qualname__", getattr(f, "__name__", "?"))
    try:
        sig = str(inspect.signature(m))
    except (TypeError, ValueError):
        sig = "(...)"
    doc = (inspect.getdoc(m) or "").strip().splitlines()
    return qual, sig, (doc[0] if doc else "")
