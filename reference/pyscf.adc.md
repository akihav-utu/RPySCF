# The PySCF module adc: Algebraic diagrammatic construction (ADC) for ionization and excited states

The Python module `pyscf.adc` itself is loaded with
`pyscf_import("adc")`; any of its attributes is then reached with `$`
and its Python name.

## Details

Every public function and class of `pyscf.adc` has an R wrapper named
`adc_<Python name>` (4 for PySCF 2.15.0), each with its own help page,
listed below. The wrappers pass only the arguments you supply, send
whole numbers as Python `int` where PySCF expects one, and send R
matrices as C-contiguous NumPy arrays. Python aliases of one object
share a help page. Methods of the returned objects are called with `$`;
they are listed on the help pages of
[`adc_ADC`](https://akihav-utu.github.io/RPySCF/reference/adc_ADC.md),
[`adc_ADC2FNO`](https://akihav-utu.github.io/RPySCF/reference/adc_ADC2FNO.md)
and
[`adc_RADC`](https://akihav-utu.github.io/RPySCF/reference/adc_RADC.md);
their arguments are converted in the same way
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)).

## Methods and solver objects

- [`adc_ADC`](https://akihav-utu.github.io/RPySCF/reference/adc_ADC.md):

  Ground state calculations.

- [`adc_ADC2FNO`](https://akihav-utu.github.io/RPySCF/reference/adc_ADC2FNO.md):

  Unrestricted ADC-based frozen natural orbital (FNO) generator.

- [`adc_RADC`](https://akihav-utu.github.io/RPySCF/reference/adc_RADC.md):

  Ground state calculations.

- [`adc_UADC`](https://akihav-utu.github.io/RPySCF/reference/adc_UADC.md):

  Ground state calculations.

## Submodules

Load them with
[`pyscf_import()`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
e.g. `pyscf_import("adc.dfadc")`: `dfadc`, `radc`, `radc_amplitudes`,
`radc_ao2mo`, `radc_ea`, `radc_ee`, `radc_fno`, `radc_ip`,
`radc_ip_cvs`, `uadc`, `uadc_amplitudes`, `uadc_ao2mo`, `uadc_ea`,
`uadc_ee`, `uadc_fno`, `uadc_ip`, `uadc_ip_cvs`.

## See also

[`pyscf_wrapped_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_wrapped_modules.md)
for all wrapped modules,
[`pyscf_modules`](https://akihav-utu.github.io/RPySCF/reference/pyscf_modules.md),
[`pyscf_import`](https://akihav-utu.github.io/RPySCF/reference/pyscf_import.md),
and the vignette
[`vignette("translating-pyscf", package = "RPySCF")`](https://akihav-utu.github.io/RPySCF/articles/translating-pyscf.md).
