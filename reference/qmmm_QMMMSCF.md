# Mixin class that adds MM point charges (or Gaussian charges) to an SCF method (`pyscf.qmmm.QMMMSCF`)

Mixin class that adds MM point charges (or Gaussian charges) to an SCF
method: the core Hamiltonian and `$energy_nuc()` include the interaction
with the MM charges. The constructor copies the attributes of `method`
and stores `mm_mol`; it is normally combined with the SCF class by
[`qmmm_mm_charge`](https://akihav-utu.github.io/RPySCF/reference/qmmm_add_mm_charges.md)
or
[`qmmm_qmmm_for_scf`](https://akihav-utu.github.io/RPySCF/reference/qmmm_qmmm_for_scf.md)
rather than called directly. \[Reconstructed based on pyscf source code,
tested to work.\] R interface to the Python object `pyscf.qmmm.QMMMSCF`.

## Usage

``` r
qmmm_QMMMSCF(method, mm_mol = NULL, ...)
```

## Arguments

- method:

  SCF (HF or DFT) object, e.g. from
  [`scf_RHF`](https://akihav-utu.github.io/RPySCF/reference/scf_RHF.md);
  its attributes are copied. \[Reconstructed based on pyscf source code,
  tested to work.\]

- mm_mol:

  MM molecule with the positions and charges of the MM particles (e.g.
  from
  [`qmmm_create_mm_mol`](https://akihav-utu.github.io/RPySCF/reference/qmmm_create_mm_mol.md)).
  `NULL` uses an empty
  [`gto_Mole`](https://akihav-utu.github.io/RPySCF/reference/gto_Mole.md).
  \[Reconstructed based on pyscf source code, tested to work.\]. PySCF
  default: `NULL`.

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.qmmm.itrf.QMMMSCF` object.

## Details

Source of the documentation: PySCF 2.15.0 has no docstring for
`pyscf.qmmm.QMMMSCF`; the description and argument texts on this page
were written for RPySCF from the PySCF source code and are marked
\[Reconstructed based on pyscf source code ...\]. Method summaries not
named in the note above the Methods list are taken from the PySCF
docstrings of the methods (copyright the PySCF developers, Apache
License 2.0).

Creates the Python object from `method`, `mm_mol` and then sets the
attributes given in `...`, the same as
`pyscf_import("qmmm")$QMMMSCF(method, mm_mol)$set(...)`. Attributes that
hold an `int` in PySCF also receive whole numbers as `int`. R matrices
are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.qmmm.itrf.QMMMSCF` object, called with
`$` and the Python argument names. Their arguments are converted like
those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$Gradients`,
`$dump_flags`, `$get_hcore`, `$nuc_grad_method`, `$undo_qmmm`
reconstructed from the PySCF source code and tested to work; of
`$to_gpu` taken from the PySCF help prose of the function the method
calls.)

- `$Gradients()`:

  Creates the SCF nuclear-gradient object extended with the
  electrostatic interaction with the MM charges; its `$kernel()` returns
  the gradient on the QM atoms as a matrix with one row per atom
  (Hartree/Bohr).

- `$dump_flags(verbose = NULL)`:

  Writes the main settings of the object (thresholds, orbital counts,
  memory limit and similar) to the output log when `verbose` is 4 or
  higher and returns the object.

- `$energy_nuc()`:

  interactions between QM nuclei and MM particles

- `$get_hcore(mol = NULL)`:

  Returns the core Hamiltonian of the QM molecule plus the electrostatic
  potential of the MM charges (point charges, or Gaussian charges when
  radii were given) as a matrix in the AO basis.

- `$nuc_grad_method()`:

  Returns the SCF nuclear-gradient object extended with the
  electrostatic interaction with the MM charges; its `$kernel()` returns
  the gradient on the QM atoms as a matrix with one row per atom
  (Hartree/Bohr).

- `$to_gpu()`:

  Convert a method to its corresponding GPU variant, and recursively
  converts all attributes of a method to cupy objects or gpu4pyscf
  objects

- `$undo_qmmm()`:

  Returns a view of the SCF object as its plain (non-QM/MM) class
  without `$mm_mol`, keeping the other attributes such as `$e_tot`; the
  original object is not changed.

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `chkfile`:

  Name of the HDF5 checkpoint file to which `$kernel()` writes the
  molecule (group `"mol"`) and the SCF results (group `"scf"`: `e_tot`,
  `mo_energy`, `mo_occ`, `mo_coeff`). By default a new temporary file in
  PySCF's temporary directory; `NULL` writes nothing. The results can be
  read back with `pyscf_import("scf.chkfile")$load(chkfile, "scf")`, or
  used as the initial guess of another calculation with
  `init_guess = "chkfile"`. \[Reconstructed based on pyscf source code,
  tested to work.\]

- `converged`:

  (Installed default: `TRUE`.)

- `cycles`:

  (Installed default: `6`.)

- `e_tot`:

  Total energy in Hartree, set by `$kernel()` (0 before): the QM energy
  in the field of the MM charges, including the interaction of the QM
  nuclei with the MM charges (not the interaction of the MM charges with
  each other). \[Reconstructed based on pyscf source code, tested to
  work.\]

- `max_memory`:

  (Installed default: `4000`.)

- `verbose`:

  (Installed default: `0`.)

## See also

[`pyscf.qmmm`](https://akihav-utu.github.io/RPySCF/reference/pyscf.qmmm.md)
for an overview of all `qmmm` wrappers; `pyscf_import("qmmm")$QMMMSCF`
for direct access to the Python object.
