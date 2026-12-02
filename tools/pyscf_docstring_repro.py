"""Reproductions of PySCF 2.15.0 docstring problems (plain Python, no R).
See pyscf_upstream_issues.md. Run: python tools/pyscf_docstring_repro.py"""
import traceback, numpy as np, pyscf
from pyscf import gto, scf, mcscf, dft
print("pyscf", pyscf.__version__, "numpy", np.__version__)

def case(name, f):
    try:
        out = f(); print(f"[{name}] OK:", out)
    except Exception as e:
        print(f"[{name}] {type(e).__name__}: {str(e).splitlines()[0][:200] if str(e) else ''}")

# 1. gto.ao_rotation_matrix: docstring says atom_new_coords = mol.atom_coords().dot(orientation.T),
#    new_orbitals_coef = u.dot(orbitals_coef)
def rot_check():
    mol = gto.M(atom="O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis="cc-pvdz", unit="Bohr")
    th = 0.7; R = np.array([[np.cos(th), -np.sin(th), 0], [np.sin(th), np.cos(th), 0], [0, 0, 1]]) @ \
                  np.array([[1, 0, 0], [0, np.cos(0.4), -np.sin(0.4)], [0, np.sin(0.4), np.cos(0.4)]])
    u = gto.ao_rotation_matrix(mol, R); S = mol.intor("int1e_ovlp")
    res = {}
    for lab, X in (("coords.dot(R.T) [docstring]", mol.atom_coords() @ R.T), ("coords.dot(R)", mol.atom_coords() @ R)):
        m2 = mol.set_geom_(X, unit="Bohr", inplace=False); S2 = m2.intor("int1e_ovlp")
        res[lab] = {"u S u^T": float(abs(u @ S @ u.T - S2).max()), "u^T S u": float(abs(u.T @ S @ u - S2).max())}
    return res
case("ao_rotation_matrix", rot_check)

# 2. gto.conc_env docstring example
def conc():
    mol1 = gto.M(atom='H 0 1 0; H 0 0 1', basis='sto3g'); mol2 = gto.M(atom='O 0 0 0', basis='sto3g')
    atm3, bas3, env3 = gto.conc_env(mol1._atm, mol1._bas, mol1._env, mol2._atm, mol2._bas, mol2._env)
    return gto.moleintor.getints('int1e_ovlp_sph', atm3, bas3, env3, range(2), range(2, 5)).shape
case("conc_env example", conc)
def conc_fixed():
    mol1 = gto.M(atom='H 0 1 0; H 0 0 1', basis='sto3g'); mol2 = gto.M(atom='O 0 0 0', basis='sto3g')
    atm3, bas3, env3 = gto.conc_env(mol1._atm, mol1._bas, mol1._env, mol2._atm, mol2._bas, mol2._env)
    return gto.moleintor.getints('int1e_ovlp_sph', atm3, bas3, env3, shls_slice=(0, 2, 2, 5)).shape
case("conc_env with shls_slice=(0,2,2,5)", conc_fixed)

# 3. gto.format_pseudo docstring example uses `pbc.format_pseudo`
def fp():
    from pyscf import pbc
    return pbc.format_pseudo({'H': 'gth-blyp', 'He': 'gth-pade'})
case("format_pseudo example (pbc.format_pseudo)", fp)
case("gto.format_pseudo instead", lambda: sorted(gto.format_pseudo({'H': 'gth-blyp', 'He': 'gth-pade'})))

# 4. dft.RKS3C docstring example: mol.RKS3C().density_fit().run() on a molecule with a basis
def rks3c():
    mol = gto.M(atom="O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis="def2-svp", verbose=0)
    return mol.RKS3C().density_fit().run().e_tot
case("RKS3C example, mol with basis", rks3c)
def rks3c_nobasis():
    mol = gto.M(atom="O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", verbose=0)
    return mol.RKS3C().density_fit().run().e_tot
case("RKS3C example, mol without basis", rks3c_nobasis)

# 5. qmmm.itrf.mm_charge_grad docstring example uses grad.hf.RHF(mf)
def gradhf():
    from pyscf import grad
    return grad.hf.RHF
case("grad.hf.RHF (qmmm mm_charge_grad example)", gradhf)

# 6. mcscf.sort_mo_by_irrep docstring example: mc.kernel(mo)[0] for N2/cc-pVTZ CASSCF(12,4)
def sort_irrep():
    mol = gto.M(atom='N 0 0 0; N 0 0 1', basis='ccpvtz', symmetry=True, verbose=0)
    mf = scf.RHF(mol); mf.kernel()
    mc = mcscf.CASSCF(mf, 12, 4)
    mo = mc.sort_mo_by_irrep({'E1gx': 4, 'E1gy': 4, 'E1ux': 2, 'E1uy': 2})
    return mc.kernel(mo)[0]
case("sort_mo_by_irrep example", sort_irrep)
