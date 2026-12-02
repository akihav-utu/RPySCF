"""Build the PySCF SMD library (libsolvent) for testing solvent_SMD in R.

The PyPI wheels of PySCF 2.15.0 do not contain libsolvent (it is built only
with the cmake option -DENABLE_SMD=ON), so solvent_SMD() energies fail with
"SMD module is not available". This script downloads the three Fortran files
of PySCF 2.15.0 from GitHub and compiles them with gfortran (e.g. from
conda-forge: conda create -n fortran -c conda-forge gfortran).

Usage:  python tools/build_libsolvent.py OUTDIR
Then set RPYSCF_LIBSOLVENT=OUTDIR/libsolvent.<so|dylib> before running
tools/args_tests_scf.R. The test loads the library into
pyscf.solvent.smd.libsolvent; the PySCF installation is not changed.
"""
import os, shutil, subprocess, sys, urllib.request

VERSION = "v2.15.0"
FILES = ["mnsol_interface.f90", "mnsol_mem.F", "mnsol.F"]
URL = "https://raw.githubusercontent.com/pyscf/pyscf/{v}/pyscf/lib/solvent/{f}"


def main(outdir):
    os.makedirs(os.path.join(outdir, "src"), exist_ok=True)
    srcs = []
    for f in FILES:
        p = os.path.join(outdir, "src", f)
        urllib.request.urlretrieve(URL.format(v=VERSION, f=f), p)
        srcs.append(p)
    fc = shutil.which("gfortran")
    if fc is None:
        sys.exit("gfortran not found on PATH")
    ext = "dylib" if sys.platform == "darwin" else "so"
    lib = os.path.join(outdir, "libsolvent." + ext)
    # same flags as pyscf/lib/solvent/CMakeLists.txt, plus a static Fortran runtime
    cmd = [fc, "-std=legacy", "-fPIC", "-O2", "-shared", "-static-libgfortran",
           "-static-libgcc", "-o", lib] + srcs
    subprocess.run(cmd, check=True)
    if sys.platform == "darwin":
        # libquadmath stays dynamic: copy it next to libsolvent and find it there
        libdir = os.path.join(os.path.dirname(os.path.dirname(fc)), "lib")
        q = os.path.join(libdir, "libquadmath.0.dylib")
        if os.path.exists(q):
            shutil.copy(q, outdir)
            subprocess.run(["install_name_tool", "-add_rpath", "@loader_path", lib], check=True)
            subprocess.run(["codesign", "-f", "-s", "-", lib, os.path.join(outdir, "libquadmath.0.dylib")],
                           check=True)
    print("built", lib)
    print("set RPYSCF_LIBSOLVENT=" + os.path.abspath(lib))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "libsolvent_build")
