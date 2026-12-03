# For given 2, 3 or 4 shells, interface for libcint to get 1e, 2e, 2-center-2e or... (`pyscf.gto.getints_by_shell`)

For given 2, 3 or 4 shells, interface for libcint to get 1e, 2e,
2-center-2e or 3-center-2e integrals R interface to the Python object
`pyscf.gto.getints_by_shell`.

## Usage

``` r
gto_getints_by_shell(intor_name, shls, atm, bas, env, comp = 1L)
```

## Arguments

- intor_name:

  str. See also `getints` for the supported intor_name

- shls:

  list of int. The AO shell-ids of the integrals

- atm:

  int32 ndarray. libcint integral function argument

- bas:

  int32 ndarray. libcint integral function argument

- env:

  float64 ndarray. libcint integral function argument

- comp:

  int. Components of the integrals, e.g. int1e_ipovlp has 3 components.
  PySCF default: `1L`.

## Value

ndarray of 2-dim to 5-dim, depending on the integral type (1e, 2e,
3c-2e, 2c2e) and the value of comp

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.getints_by_shell` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `comp` are sent as Python `int`. R matrices are sent
as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.getints_by_shell` (PySCF 2.15.0), with the
Python names and calls in it written in R. The examples are R code using
the RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after
them are the output printed by PySCF.


    For given 2, 3 or 4 shells, interface for libcint to get 1e, 2e,
    2-center-2e or 3-center-2e integrals

    Args:
        intor_name : str
            See also getints for the supported intor_name
        shls : list of int
            The AO shell-ids of the integrals
        atm : int32 ndarray
            libcint integral function argument
        bas : int32 ndarray
            libcint integral function argument
        env : float64 ndarray
            libcint integral function argument

    Kwargs:
        comp : int
            Components of the integrals, e.g. int1e_ipovlp has 3 components.

    Returns:
        ndarray of 2-dim to 5-dim, depending on the integral type (1e,
        2e, 3c-2e, 2c2e) and the value of comp

    Examples:
        The gradients of the spherical 2e integrals

    > mol$build(atom = "H 0 0 0; H 0 0 1.1", basis = "sto-3g")
    > gto_getints_by_shell("int2e_ip1_sph", c(0L, 1L, 0L, 1L), mol$`_atm`,
    +     mol$`_bas`, mol$`_env`, comp = 3L)
    [[[[[-0.        ]]]]
      [[[[-0.        ]]]]
      [[[[-0.08760462]]]]]

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$getints_by_shell` for direct access
to the Python object.
