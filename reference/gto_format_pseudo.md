# Convert the input pseudo (dict) to the internal data format (`pyscf.gto.format_pseudo`)

Convert the input `pseudo` (dict) to the internal data format. The
scalar potential is structured as:: R interface to the Python object
`pyscf.gto.format_pseudo`.

## Usage

``` r
gto_format_pseudo(pseudo_tab)
```

## Arguments

- pseudo_tab:

  dict. Similar to `pseudo` (a dict), it \*\*cannot\*\* be a str

## Value

Formatted `pseudo`

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.gto.format_pseudo` (copyright the
PySCF developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). R
matrices are sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.gto.format_pseudo` (PySCF 2.15.0), with the Python
names and calls in it written in R. The examples are R code using the
RPySCF wrappers, shown with R's prompts (`>`, `+`); the lines after them
are the output printed by PySCF.


    Convert the input pseudo (dict) to the internal data format. The
    scalar potential is structured as::

       { atom: ( (nelec_s, nele_p, nelec_d, ...),
                rloc, nexp, (cexp_1, cexp_2, ..., cexp_nexp),
                nproj_types,
                (r1, nproj1, ( (hproj1[1,1], hproj1[1,2], ..., hproj1[1,nproj1]),
                               (hproj1[2,1], hproj1[2,2], ..., hproj1[2,nproj1]),
                               ...
                               (hproj1[nproj1,1], hproj1[nproj1,2], ...        ) )),
                (r2, nproj2, ( (hproj2[1,1], hproj2[1,2], ..., hproj2[1,nproj1]),
                ... ) )
                )
        ... }

    GTH potentials with spin-orbit coupling (SOC) data use a two-item header
    (nproj_types, 'SOC') at index 4 and append a SOC matrix kproj to each
    angular-momentum channel::

       { atom: ( (nelec_s, nele_p, nelec_d, ...),
                rloc, nexp, (cexp_1, cexp_2, ..., cexp_nexp),
                (nproj_types, 'SOC'),
                (r1, nproj1, ( (hproj1[1,1], hproj1[1,2], ..., hproj1[1,nproj1]),
                               (hproj1[2,1], hproj1[2,2], ..., hproj1[2,nproj1]),
                               ...
                               (hproj1[nproj1,1], hproj1[nproj1,2], ...        ) ),
                             ( (kproj1[1,1], kproj1[1,2], ..., kproj1[1,nproj1]),
                               (kproj1[2,1], kproj1[2,2], ..., kproj1[2,nproj1]),
                               ...
                               (kproj1[nproj1,1], kproj1[nproj1,2], ...        ) )),
                ... ) )
                )
        ... }

    Each kproj is a symmetric matrix, with the same shape as hproj in the same channel.

    Args:
        pseudo_tab : dict
            Similar to pseudo (a dict), it **cannot** be a str

    Returns:
        Formatted pseudo

    Examples:

    > gto_format_pseudo(list(H = "gth-blyp", He = "gth-pade"))
    {'H': [[1],
        0.2, 2, [-4.19596147, 0.73049821], 0],
     'He': [[2],
        0.2, 2, [-9.1120234, 1.69836797], 0]}

## See also

[`gto`](https://akihav-utu.github.io/RPySCF/reference/gto.md) for an
overview of all `gto` wrappers; `gto$format_pseudo` for direct access to
the Python object.
