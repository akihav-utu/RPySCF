# Convert the input ecp (dict) to the internal data format:: (`pyscf.gto.format_ecp`)

Convert the input `ecp` (dict) to the internal data format:: R interface
to the Python object `pyscf.gto.format_ecp`.

## Usage

``` r
gto_format_ecp(ecp_tab)
```

## Arguments

- ecp_tab:

  A named list with one entry per element (or atom label): either the
  name of an ECP (e.g. `"lanl2dz"`) or the ECP in internal format, as
  given to `mol$ecp`. \[Reconstructed based on pyscf source code, tested
  to work.\]

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.format_ecp` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.format_ecp` (PySCF 2.15.0), with the Python
names and calls in it written in R.


    Convert the input ecp (dict) to the internal data format::

      { atom: (nelec,  # core electrons
               ((l,  # l=-1 for UL, l>=0 for Ul to indicate |l><l|
                 (((exp_1, c_1),  # for r^0
                   (exp_2, c_2),
                   ...),
                  ((exp_1, c_1),  # for r^1
                   (exp_2, c_2),
                   ...),
                  ((exp_1, c_1),  # for r^2
                   ...))))),
       ...}

    For the scalar ECP, l=-1 denotes the local (UL) potential; l>=0 denotes a
    semilocal channel with angular projector \sum_m |lm><lm|.

    Relativistic ECPs may also include the spin-orbit operator

    H^{\mathrm{SO}} = \hat{\mathbf{s}} \cdot \sum_l
        2/(2l+1) U_SO(r) \sum_{mm'} |lm><lm|\hat{\mathbf{l}} |lm'><lm'|

    See more details in NWChem ECP overview (https://nwchemgit.github.io/ECP.html#overview).
    The radial SOC potential, 2/(2l+1) U_SO(r), is fit into Gaussians.
    These fitting coefficients are stored in the third column of each Gaussian
    term, alongside the scalar coefficient::

        {atom: (nelec,
                ((l, (((exp_1, c_1, c_soc_1), ...),  # r^0
                      ((exp_1, c_1, c_soc_1), ...),  # r^1
                      ((exp_1, c_1, c_soc_1), ...),  # r^2
                      ...)),

    The scalar and SOC coefficients share the exponent and radial order.
    c_soc already includes the factor 2/(2*l+1).

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$format_ecp` for direct access to
the Python object.
