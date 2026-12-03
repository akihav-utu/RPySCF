# Print PySCF objects

Compact summaries of PySCF `Mole` and SCF objects. The underlying Python
object is returned unchanged; all of its attributes and methods remain
available through `$`.

## Usage

``` r
# S3 method for class 'pyscf.gto.mole.Mole'
print(x, ...)

# S3 method for class 'pyscf.scf.hf.SCF'
print(x, ...)
```

## Arguments

- x:

  A PySCF object.

- ...:

  Ignored.

## Value

`x`, invisibly.
