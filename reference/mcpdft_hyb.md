# Convenience function to write "hybrid" xc functional in terms of only one parameter (`pyscf.mcpdft.hyb`)

Convenience function to write "hybrid" xc functional in terms of only
one parameter R interface to the Python object `pyscf.mcpdft.hyb`.

## Usage

``` r
mcpdft_hyb(xc_code, hyb, hyb_type = 1L)
```

## Arguments

- xc_code:

  string. As used in dft\$libxc. An exception is raised if it is already
  a hybrid or contains a kinetic-energy functional component.

- hyb:

  float. Parameter(s) defining the "hybridization" which is handled in
  various ways according to hyb_type

- hyb_type:

  int or string. The type of hybrid functional. Current options are: - 0
  or 'translation': Hybrid fnal is 'hyb\*HF + (1-hyb)\*x_code, hyb\*HF +
  c_code'. Based on the idea that 'exact exchange' of the translated
  functional corresponds to exchange plus correlation energy of the
  underlying wave function. Requires len (hyb) == 1. - 1 or 'average':
  Hybrid fnal is 'hyb\*HF + (1-hyb)\*x_code, hyb\*HF + (1-hyb)\*c_code'.
  Based on the idea that hyb = 1 recovers the wave function energy
  itself. Requires len (hyb) == 1. - 2 or 'diagram': Hybrid fnal is
  'hyb\*HF + (1-hyb)\*x_code, c_code'. Based on the idea that the
  exchange energy of the wave function somehow can be meaningfully
  separated from the correlation energy. Requires len (hyb) == 1. - 3 or
  'lambda': as in arXiv:1911.11162v1. Based on existing 'double-hybrid'
  functionals. Requires len (hyb) == 1. - 4 or 'scaling': Hybrid fnal is
  'a\*HF + (1-a)\*x_code, a\*HF + (1-a^b)\*c_code' where a = hyb\[0\]
  and b = 1 + hyb\[1\]. Based on the scaling inequalities proven by Levy
  and Perdew in PRA 32, 2010 (1985): E_c\[rho_a\] \< a\*E_c\[rho\] if a
  \< 1 and E_c\[rho_a\] \> a\*E_c\[rho\] if a \> 1; BUT E_c\[rho_a\] ~/~
  a^2 E_c\[rho\], implying that E_c\[rho_a\] ~ a^b E_c\[rho\] with b \>
  1 unknown. Requires len (hyb) == 2. PySCF default: `1L`.

## Value

The Python return value, converted to R where possible.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.mcpdft.hyb` (copyright the PySCF
developers, Apache License 2.0; original documentation at
<https://pyscf.org>), with Python names and calls written in R. RPySCF
added the notes on calling from R, some page titles, the texts marked
\[Reconstructed based on pyscf source code ...\] or \[Taken from pyscf
help prose\].

Arguments are passed to Python by name. Only the arguments you supply
are sent, so omitted ones take the PySCF defaults (shown in the usage
when they can be written in R; `NULL` stands for Python `None`). Whole
numbers given for `hyb_type` are sent as Python `int`. R matrices are
sent as C-contiguous NumPy arrays.

## PySCF documentation

Docstring of `pyscf.mcpdft.hyb` (PySCF 2.15.0), with the Python names
and calls in it written in R.


    Convenience function to write "hybrid" xc functional in terms of
    only one parameter

    Args:
        xc_code : string
            As used in dft$libxc. An exception is raised if it
            is already a hybrid or contains a kinetic-energy
            functional component.
        hyb : float
            Parameter(s) defining the "hybridization" which is
            handled in various ways according to hyb_type

    Kwargs:
        hyb_type : int or string
            The type of hybrid functional. Current options are:
            - 0 or 'translation': Hybrid fnal is
                'hyb*HF + (1-hyb)*x_code, hyb*HF + c_code'.
                Based on the idea that 'exact exchange' of the
                translated functional corresponds to exchange plus
                correlation energy of the underlying wave function.
                Requires len (hyb) == 1.
            - 1 or 'average': Hybrid fnal is
                'hyb*HF + (1-hyb)*x_code, hyb*HF + (1-hyb)*c_code'.
                Based on the idea that hyb = 1 recovers the wave
                function energy itself. Requires len (hyb) == 1.
            - 2 or 'diagram': Hybrid fnal is
                'hyb*HF + (1-hyb)*x_code, c_code'.
                Based on the idea that the exchange energy of the
                wave function somehow can be meaningfully separated
                from the correlation energy. Requires len (hyb) == 1.
            - 3 or 'lambda': as in arXiv:1911.11162v1. Based on
                existing 'double-hybrid' functionals. Requires
                len (hyb) == 1.
            - 4 or 'scaling': Hybrid fnal is
                'a*HF + (1-a)*x_code, a*HF + (1-a^b)*c_code'
                where a = hyb[0] and b = 1 + hyb[1]. Based on the
                scaling inequalities proven by Levy and Perdew in
                PRA 32, 2010 (1985):
                E_c[rho_a] < a*E_c[rho] if a < 1 and
                E_c[rho_a] > a*E_c[rho] if a > 1;
                BUT
                E_c[rho_a] ~/~ a^2 E_c[rho], implying that
                E_c[rho_a] ~ a^b E_c[rho] with b > 1 unknown.
                Requires len (hyb) == 2.

## See also

[`pyscf.mcpdft`](https://akihav-utu.github.io/RPySCF/reference/pyscf.mcpdft.md)
for an overview of all `mcpdft` wrappers; `pyscf_import("mcpdft")$hyb`
for direct access to the Python object.
