# Velocity Verlet algorithm (`pyscf.md.NVE`)

Velocity Verlet algorithm R interface to the Python object
`pyscf.md.NVE`.

## Usage

``` r
md_NVE(method, ...)
```

## Arguments

- method:

  lib\$GradScanner or grad\$rhf\$GradientsBase instance, or

- ...:

  Attributes to set on the new object, as with `x$set(name = value)`;
  see section 'Attributes'.

## Value

A `pyscf.md.integrators.VelocityVerlet` object.

## Details

Source of the documentation: the texts on this page are based on the
PySCF 2.15.0 docstrings of `pyscf.md.NVE` and of the methods of the
returned object (copyright the PySCF developers, Apache License 2.0;
original documentation at <https://pyscf.org>), with Python names and
calls written in R. RPySCF added the notes on calling from R, some page
titles, the texts marked \[Reconstructed based on pyscf source code
...\] or \[Taken from pyscf help prose\], and the method summaries named
in the note above the Methods list.

Creates the Python object from `method` and then sets the attributes
given in `...`, the same as `pyscf_import("md")$NVE(method)$set(...)`.
Attributes that hold an `int` in PySCF also receive whole numbers as
`int`. R matrices are sent as C-contiguous NumPy arrays.

## Methods

Methods of the returned `pyscf.md.integrators.VelocityVerlet` object,
called with `$` and the Python argument names. Their arguments are
converted like those of the wrappers
([`pyscf_conversion`](https://akihav-utu.github.io/RPySCF/reference/pyscf_conversion.md)):
(Methods without a PySCF docstring; summaries of `$dump_input`
reconstructed from the PySCF source code and tested to work.)

- `$check_sanity()`:

  Check input of class/object attributes, check whether a class method
  is overwritten

- `$compute_kinetic_energy()`:

  Compute the kinetic energy of the current frame

- `$dump_input(verbose = NULL)`:

  Writes the time step `$dt`, the number of steps and the initial
  velocities `$veloc` to the output and returns `NULL`; `$veloc` must be
  set (it is `NULL` before `$kernel()`).

- `$kernel(veloc = NULL, steps = NULL, dump_flags = TRUE, verbose = NULL)`:

  Runs the molecular dynamics simulation

- `$temperature()`:

  Returns the temperature of the system

## Attributes

Attributes of the returned object; they can be given in `...` or changed
later with `x$name <- value`. Defaults are those of the installed PySCF.

- `accel`:

  ndarray. Current acceleration for the simulation. Values are given in
  atomic units (Bohr/a.u.^2). Dimensions is (natm, 3) such as \[\[x1,
  y1, z1\], \[x2, y2, z2\], \[x3, y3, z3\]\]. (Installed default:
  `NULL`.)

- `callback`:

  (Installed default: `NULL`.)

- `data_output`:

  (Installed default: `NULL`.)

- `dt`:

  (Installed default: `10`.)

- `ekin`:

  (Installed default: `NULL`.)

- `epot`:

  (Installed default: `NULL`.)

- `frames`:

  (Installed default: `NULL`.)

- `incore_anyway`:

  (Installed default: `FALSE`.)

- `steps`:

  (Installed default: `1`.)

- `time`:

  (Installed default: `0`.)

- `trajectory_output`:

  (Installed default: `NULL`.)

- `veloc`:

  (Installed default: `NULL`.)

- `verbose`:

  (Installed default: `0`.)

## PySCF documentation

Docstring of `pyscf.md.NVE` (PySCF 2.15.0), with the Python names and
calls in it written in R.


    Velocity Verlet algorithm

    Args:
        method : lib$GradScanner or grad$rhf$GradientsBase instance, or
        has nuc_grad_method method.
            Method by which to compute the energy gradients and energies
            in order to propagate the equations of motion. Realistically,
            it can be any callable object such that it returns the energy
            and potential energy gradient when given a mol.

    Attributes:
        accel : ndarray
            Current acceleration for the simulation. Values are given
            in atomic units (Bohr/a.u.^2). Dimensions is (natm, 3) such as

             [[x1, y1, z1],
             [x2, y2, z2],
             [x3, y3, z3]]

## See also

[`pyscf.md`](https://akihav-utu.github.io/RPySCF/reference/pyscf.md.md)
for an overview of all `md` wrappers; `pyscf_import("md")$NVE` for
direct access to the Python object.
