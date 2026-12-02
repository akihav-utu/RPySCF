# Help summaries for PySCF 2.15.0 methods without a docstring (RPySCF help pages).
# BY_NAME: default text per method name; FAMILY: (class paths, {method: text}), first match wins,
# matched per method (a FAMILY entry applies only to the method names in its dict).
# BASIS / TESTS / UNTESTED keys: "<method>" or "<method> :: <family label>".
# Tests are base-R scripts using RPySCF; method_tests_names.R runs all of them.

BY_NAME = {'dump_flags': 'Writes the main settings of the object (thresholds, orbital counts, memory limit and '
               'similar) to the output log when \\code{verbose} is 4 or higher and returns the object.',
 'density_fit': 'Returns a new density-fitted version of this method (for example a DF-MP2 object for MP2) '
                'built on the same mean-field object, with auxiliary basis \\code{auxbasis} or a default '
                'one; the original object is not changed.',
 'ao2mo': 'Transforms the two-electron integrals to the molecular orbitals \\code{mo_coeff} (default: the '
          'active orbitals of the object) and returns an ERIs object with the needed integral blocks as '
          'fields (e.g. \\code{$ovov}, or \\code{$pppp} for CCSDT/CCSDTQ) and \\code{$fock}.',
 'dump_chk': 'Saves the correlation energy, the amplitudes (the CI vector for CISD) and the \\code{frozen} '
             'setting to the HDF5 file named in \\code{chkfile} and returns \\code{NULL}; if \\code{chkfile} '
             'is empty, nothing is written and the object is returned.',
 'energy_nuc': 'Returns the nuclear repulsion energy of the molecule in Hartree as a single number.',
 'get_e_hf': 'Returns the Hartree-Fock reference energy in Hartree: \\code{e_tot} of the converged '
             'mean-field object, or the HF energy recomputed for the orbitals \\code{mo_coeff} when other '
             'orbitals are given.',
 'get_hcore': 'Returns the one-electron core Hamiltonian (kinetic energy plus nuclear attraction) of the '
              'underlying mean-field object as a matrix in the AO basis.',
 'get_ovlp': 'Returns the overlap derivative integrals used for nuclear gradients, minus '
             '\\code{mol$intor("int1e_ipovlp", comp = 3)}, as a 3 x nao x nao array (x, y, z).',
 'nuc_grad_method': 'Returns a new nuclear-gradient object for this method; its \\code{$kernel()} returns '
                    'the energy gradient as a matrix with one row per atom and columns x, y, z '
                    '(Hartree/Bohr).',
 'Gradients': 'Creates the nuclear-gradient object for this method, as \\code{$nuc_grad_method()} does; its '
              '\\code{$kernel()} returns the energy gradient as a matrix with one row per atom and columns '
              'x, y, z (Hartree/Bohr).',
 'set_frozen': 'Sets \\code{frozen} in place and returns the object: \\code{method = "auto"} freezes the '
               'chemical core orbitals (counted in spin orbitals for generalized methods), \\code{method = '
               '"window"} the orbitals with energies (Hartree) outside \\code{window}, as 0-based indices.',
 'get_nmo': 'Returns the number of active (not frozen) molecular orbitals as an integer.',
 'get_nocc': 'Returns the number of active (not frozen) occupied molecular orbitals as an integer.',
 'to_gpu': 'Not implemented for this class in PySCF 2.15.0 (there is no GPU version of it); calling it '
           'raises an error.',
 'sfx2c1e': 'Replaces the mean-field object by its spin-free X2C (scalar-relativistic) version, reruns the '
            'SCF, copies the new orbitals into this object and returns it (modified in place).',
 'x2c': 'Same as \\code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C '
        '(scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and returns '
        'it (modified in place).',
 'x2c1e': 'Same as \\code{$sfx2c1e()}: replaces the mean-field object by its spin-free X2C '
          '(scalar-relativistic) version, reruns the SCF, copies the new orbitals into this object and '
          'returns it (modified in place).'}

FAMILY = [(('pyscf.gw.gw_ac.GWAC',
   'pyscf.lo.boys.Boys',
   'pyscf.lo.edmiston.EdmistonRuedenberg',
   'pyscf.lo.pipek.PipekMezey',
   'pyscf.lo.pipek.PipekMezeyComplex',
   'pyscf.fci.selected_ci.SelectedCI',
   'pyscf.mrpt.nevpt2.NEVPT',
   'pyscf.mcscf.umc1step.UCASSCF',
   'pyscf.tdscf.ghf.TDHF',
   'pyscf.tdscf.gks.TDDFT',
   'pyscf.tdscf.rhf.TDA',
   'pyscf.tdscf.rhf.TDHF',
   'pyscf.tdscf.rks.TDDFT',
   'pyscf.tdscf.uhf.TDHF',
   'pyscf.tdscf.uks.TDDFT'),
  {'dump_flags': 'Writes the main settings of the object (thresholds, orbital counts and similar) to the '
                 'output log when \\code{verbose} is 4 or higher; returns \\code{NULL}.'}),
 (('pyscf.dft.dks.DKS',
   'pyscf.dft.dks.RDKS',
   'pyscf.dft.gks.GKS',
   'pyscf.dft.rks.RKS',
   'pyscf.dft.rkspu.RKSpU',
   'pyscf.dft.roks.ROKS',
   'pyscf.dft.uks.UKS',
   'pyscf.dft.ukspu.UKSpU',
   'pyscf.lib.misc.DFT3CGKS',
   'pyscf.lib.misc.DFT3CRKS',
   'pyscf.lib.misc.DFT3CROKS',
   'pyscf.lib.misc.DFT3CUKS',
   'pyscf.scf.dhf.DHF',
   'pyscf.scf.ghf.GHF',
   'pyscf.scf.hf.RHF',
   'pyscf.scf.rohf.ROHF',
   'pyscf.scf.uhf.UHF',
   'pyscf.solvent._attach_solvent.PCMRHF',
   'pyscf.solvent._attach_solvent.SMDRHF',
   'pyscf.x2c.dft.RKS',
   'pyscf.x2c.dft.UKS',
   'pyscf.x2c.x2c.RHF',
   'pyscf.x2c.x2c.UHF'),
  {'density_fit': 'Returns a new copy of this mean-field object that builds the Coulomb and exchange '
                  'matrices with density fitting (auxiliary basis \\code{auxbasis}, default chosen from the '
                  'orbital basis; \\code{only_dfj = TRUE} fits only Coulomb); the original is unchanged.'}),
 (('pyscf.adc.radc.RADC', 'pyscf.adc.radc_fno.RADC2FNO', 'pyscf.adc.uadc.UADC'),
  {'density_fit': 'Attaches a new density-fitting object (\\code{$with_df}) with auxiliary basis '
                  '\\code{auxbasis} to this object in place and returns it; without \\code{auxbasis} the '
                  'mean-field object must itself be density-fitted, because its auxiliary basis is reused.'}),
 (('pyscf.mcscf.df.DFCASCI', 'pyscf.mcscf.df.DFCASSCF'),
  {'density_fit': 'Returns this object unchanged when \\code{auxbasis} (by default chosen from the orbital '
                  'basis) equals its current auxiliary basis, otherwise a copy with a new density-fitting '
                  'object for \\code{auxbasis}.'}),
 (('pyscf.cc.gccsd.GCCSD',
   'pyscf.cc.qcisd.QCISD',
   'pyscf.cc.rccsdt.RCCSDT',
   'pyscf.cc.rccsdtq.RCCSDTQ',
   'pyscf.cc.uccsdt.UCCSDT',
   'pyscf.ci.cisd.RCISD',
   'pyscf.ci.gcisd.GCISD',
   'pyscf.ci.ucisd.UCISD'),
  {'density_fit': 'Not implemented for this class in PySCF 2.15.0; calling it raises an error.'}),
 (('pyscf.df.df.DF',),
  {'ao2mo': 'Returns the two-electron integrals (ij|kl) over the orbitals \\code{mo_coeffs} (one coefficient '
            'matrix, or a list of four) computed from the density-fitting tensors, as a matrix with one row '
            'per orbital pair ij and one column per pair kl (only pairs with i >= j when \\code{compact = '
            'TRUE}).'}),
 (('pyscf.df.df.DF4C',),
  {'ao2mo': 'Not implemented for this class in PySCF 2.15.0; calling it raises an error.'}),
 (('pyscf.mcscf.df.DFCASSCF',),
  {'ao2mo': 'Returns the density-fitted integral intermediates for the CASSCF orbital optimisation for '
            '\\code{mo_coeff} (default: the orbitals of the object), as an object with fields \\code{$ppaa} '
            'and \\code{$papa} (HDF5 datasets in a temporary file) and the matrices \\code{$j_pc}, '
            '\\code{$k_pc} and \\code{$vhf_c}.'}),
 (('pyscf.cc.rccsdt.RCCSDT', 'pyscf.cc.rccsdtq.RCCSDTQ', 'pyscf.cc.uccsdt.UCCSDT'),
  {'dump_chk': 'Saves the correlation energy, the amplitudes (\\code{tamps}) and the \\code{frozen} setting '
               'to the HDF5 file named in \\code{chkfile} and returns the object; if \\code{chkfile} is '
               'empty, nothing is written.'}),
 (('pyscf.agf2.ragf2.RAGF2', 'pyscf.agf2.uagf2.UAGF2'),
  {'dump_chk': "Saves the Green's function, the self-energy and the orbital data under the key \\code{key} "
               '(default \\code{"agf2"}) in the HDF5 file \\code{chkfile} (default: the \\code{chkfile} of '
               'the object) and returns the object; nothing is written when no file is set.'}),
 (('pyscf.dft.dks.DKS', 'pyscf.dft.dks.RDKS', 'pyscf.scf.dhf.DHF'),
  {'get_hcore': 'Returns the four-component Dirac core Hamiltonian (large- and small-component blocks) of '
                '\\code{mol} (default: the molecule of the object) as a complex matrix of dimension 2 * '
                '\\code{mol$nao_2c()}.'}),
 (('pyscf.grad.dhf.Gradients',),
  {'get_hcore': 'Returns the derivative integrals of the four-component core Hamiltonian used for nuclear '
                'gradients as a complex 3 x n x n array (x, y, z; n = 2 * \\code{mol$nao_2c()}).'}),
 (('pyscf.mcscf.ucasci.UCASCI', 'pyscf.mcscf.umc1step.UCASSCF'),
  {'get_hcore': 'Returns the core Hamiltonian of the mean-field object twice, as a list of two identical AO '
                'matrices (alpha, beta).'}),
 (('pyscf.qmmm.itrf.QMMMSCF',),
  {'get_hcore': 'Returns the core Hamiltonian of the QM molecule plus the electrostatic potential of the MM '
                'charges (point charges, or Gaussian charges when radii were given) as a matrix in the AO '
                'basis.'}),
 (('pyscf.x2c.dft.RKS', 'pyscf.x2c.dft.UKS', 'pyscf.x2c.x2c.RHF', 'pyscf.x2c.x2c.UHF'),
  {'get_hcore': 'Returns the one-electron X2C Hamiltonian in the two-component spinor basis as a complex '
                'matrix of dimension \\code{mol$nao_2c()}.'}),
 (('pyscf.dft.dks.DKS', 'pyscf.dft.dks.RDKS', 'pyscf.scf.dhf.DHF'),
  {'get_ovlp': 'Returns the four-component overlap matrix of \\code{mol} as a complex block-diagonal matrix '
               'of dimension 2 * \\code{mol$nao_2c()}: spinor overlap (large component) and kinetic metric '
               'divided by twice the squared speed of light (small component).'}),
 (('pyscf.grad.dhf.Gradients',),
  {'get_ovlp': 'Returns the overlap derivative integrals of the four-component basis used for nuclear '
               'gradients as a complex 3 x n x n array (x, y, z; n = 2 * \\code{mol$nao_2c()}).'}),
 (('pyscf.x2c.dft.RKS', 'pyscf.x2c.dft.UKS', 'pyscf.x2c.x2c.RHF', 'pyscf.x2c.x2c.UHF'),
  {'get_ovlp': 'Returns the overlap matrix of the two-component spinor basis as a complex matrix of '
               'dimension \\code{mol$nao_2c()}.'}),
 (('pyscf.cc.gccsd.GCCSD',
   'pyscf.cc.qcisd.QCISD',
   'pyscf.cc.rccsdt.RCCSDT',
   'pyscf.cc.rccsdtq.RCCSDTQ',
   'pyscf.cc.uccsdt.UCCSDT',
   'pyscf.mcscf.df.DFCASCI',
   'pyscf.mcscf.umc1step.UCASSCF',
   'pyscf.mp.gmp2.GMP2',
   'pyscf.mp.romp2.ROMP2',
   'pyscf.tdscf.ghf.TDHF',
   'pyscf.tdscf.gks.TDDFT'),
  {'nuc_grad_method': 'Not implemented for this class in PySCF 2.15.0; calling it raises an error.'}),
 (('pyscf.ci.gcisd.GCISD',),
  {'nuc_grad_method': 'Returns an RCISD gradient object (\\code{pyscf.grad.cisd.Gradients}), but for GCISD '
                      'its \\code{$kernel()} fails in PySCF 2.15.0 (array shape mismatch), so GCISD nuclear '
                      'gradients are not available.'}),
 (('pyscf.qmmm.itrf.QMMMSCF',),
  {'nuc_grad_method': 'Returns the SCF nuclear-gradient object extended with the electrostatic interaction '
                      'with the MM charges; its \\code{$kernel()} returns the gradient on the QM atoms as a '
                      'matrix with one row per atom (Hartree/Bohr).'}),
 (('pyscf.tdscf.rhf.TDA',
   'pyscf.tdscf.rhf.TDHF',
   'pyscf.tdscf.rks.TDDFT',
   'pyscf.tdscf.uhf.TDHF',
   'pyscf.tdscf.uks.TDDFT'),
  {'nuc_grad_method': 'Returns the excited-state gradient object, as \\code{$Gradients()} does (an error for '
                      'density-fitted SCF objects); its \\code{$kernel(state = )} returns the gradient of '
                      'excited state \\code{state} (default 1, the lowest) as a matrix with one row per atom '
                      '(Hartree/Bohr).'}),
 (('pyscf.mcscf.addons.StateAverageMCSCF',),
  {'nuc_grad_method': 'Returns a state-averaged CASSCF gradient object; its \\code{$kernel(state = )} '
                      'returns the gradient of the 0-based root \\code{state} as a matrix with one row per '
                      'atom (Hartree/Bohr).'}),
 (('pyscf.solvent._attach_solvent.PCMRHF', 'pyscf.solvent._attach_solvent.SMDRHF'),
  {'nuc_grad_method': 'Returns a nuclear-gradient object that includes the solvent-model contribution; its '
                      '\\code{$kernel()} returns the gradient as a matrix with one row per atom '
                      '(Hartree/Bohr).'}),
 (('pyscf.tdscf.ghf.TDHF', 'pyscf.tdscf.gks.TDDFT'),
  {'Gradients': 'Not implemented for this class in PySCF 2.15.0; calling it raises an error.'}),
 (('pyscf.ci.gcisd.GCISD',),
  {'Gradients': 'Returns an RCISD gradient object (\\code{pyscf.grad.cisd.Gradients}), but for GCISD its '
                '\\code{$kernel()} fails in PySCF 2.15.0 (array shape mismatch), so GCISD nuclear gradients '
                'are not available.'}),
 (('pyscf.mp.romp2.ROMP2',),
  {'Gradients': 'Returns a UMP2 gradient object (\\code{pyscf.grad.ump2.Gradients}), but its '
                '\\code{$kernel()} fails for ROMP2 in PySCF 2.15.0 (error in an array operation), so ROMP2 '
                'nuclear gradients are not available.'}),
 (('pyscf.qmmm.itrf.QMMMSCF',),
  {'Gradients': 'Creates the SCF nuclear-gradient object extended with the electrostatic interaction with '
                'the MM charges; its \\code{$kernel()} returns the gradient on the QM atoms as a matrix with '
                'one row per atom (Hartree/Bohr).'}),
 (('pyscf.tdscf.rhf.TDA',
   'pyscf.tdscf.rhf.TDHF',
   'pyscf.tdscf.rks.TDDFT',
   'pyscf.tdscf.uhf.TDHF',
   'pyscf.tdscf.uks.TDDFT'),
  {'Gradients': 'Creates the excited-state gradient object (an error for density-fitted SCF objects); its '
                '\\code{$kernel(state = )} returns the gradient of excited state \\code{state} (default 1, '
                'the lowest) as a matrix with one row per atom (Hartree/Bohr).'}),
 (('pyscf.mcscf.addons.StateAverageMCSCF', 'pyscf.mcscf.addons.StateAverageMCSCFSolver'),
  {'Gradients': 'Creates a state-averaged CASSCF gradient object; its \\code{$kernel(state = )} returns the '
                'gradient of the 0-based root \\code{state} as a matrix with one row per atom '
                '(Hartree/Bohr).'}),
 (('pyscf.cc.uccsd.UCCSD',
   'pyscf.cc.uccsdt.UCCSDT',
   'pyscf.ci.ucisd.UCISD',
   'pyscf.mp.romp2.ROMP2',
   'pyscf.mp.ump2.UMP2'),
  {'get_nmo': 'Returns the numbers of active (not frozen) alpha and beta molecular orbitals as a list of two '
              'integers.'}),
 (('pyscf.cc.uccsd.UCCSD',
   'pyscf.cc.uccsdt.UCCSDT',
   'pyscf.ci.ucisd.UCISD',
   'pyscf.mp.romp2.ROMP2',
   'pyscf.mp.ump2.UMP2'),
  {'get_nocc': 'Returns the numbers of active (not frozen) occupied alpha and beta molecular orbitals as a '
               'list of two integers.'}),
 (('pyscf.qmmm.mm_mole.Mole',),
  {'to_gpu': 'Returns a GPU (gpu4pyscf) version of the molecule; requires the optional Python package '
             'gpu4pyscf and a CUDA GPU, and raises an error when gpu4pyscf is not installed.'}),
 (('pyscf.dft.dks.RDKS', 'pyscf.x2c.dft.RKS', 'pyscf.x2c.x2c.RHF'),
  {'sfx2c1e': 'Not implemented for this class in PySCF 2.15.0; calling it raises an error.'}),
 (('pyscf.dft.dks.RDKS',),
  {'x2c': 'Returns a new two-component X2C Kohn-Sham object (\\code{\\link{x2c_RKS}}) with the settings of '
          'this object, not yet run; like \\code{\\link{dft_RDKS}} itself, it requires the optional zquatev '
          'library.'}),
 (('pyscf.dft.dks.RDKS',),
  {'x2c1e': 'Returns a new two-component X2C Kohn-Sham object (\\code{\\link{x2c_RKS}}) with the settings of '
            'this object, not yet run; like \\code{\\link{dft_RDKS}} itself, it requires the optional '
            'zquatev library.'}),
 (('pyscf.x2c.dft.RKS', 'pyscf.x2c.x2c.RHF'),
  {'x2c': 'Returns the object itself, which already uses the X2C Hamiltonian.'}),
 (('pyscf.x2c.dft.RKS', 'pyscf.x2c.x2c.RHF'),
  {'x2c1e': 'Returns the object itself, which already uses the X2C Hamiltonian.'})]

FAMILY_LABELS = ['dump_flags :: returns NULL',
 'density_fit :: SCF',
 'density_fit :: ADC',
 'density_fit :: DF-CAS',
 'density_fit :: not implemented',
 'ao2mo :: DF',
 'ao2mo :: not implemented',
 'ao2mo :: DFCASSCF',
 'dump_chk :: high-order CC',
 'dump_chk :: AGF2',
 'get_hcore :: DHF',
 'get_hcore :: DHF gradient',
 'get_hcore :: UCASCI',
 'get_hcore :: QMMM',
 'get_hcore :: X2C',
 'get_ovlp :: DHF',
 'get_ovlp :: DHF gradient',
 'get_ovlp :: X2C',
 'nuc_grad_method :: not implemented',
 'nuc_grad_method :: GCISD fails',
 'nuc_grad_method :: QMMM',
 'nuc_grad_method :: TDDFT',
 'nuc_grad_method :: state average',
 'nuc_grad_method :: solvent',
 'Gradients :: not implemented',
 'Gradients :: GCISD fails',
 'Gradients :: ROMP2 fails',
 'Gradients :: QMMM',
 'Gradients :: TDDFT',
 'Gradients :: state average',
 'get_nmo :: unrestricted',
 'get_nocc :: unrestricted',
 'to_gpu :: Mole',
 'sfx2c1e :: not implemented',
 'x2c :: RDKS',
 'x2c1e :: RDKS',
 'x2c :: X2C',
 'x2c1e :: X2C']

BASIS = {'dump_flags': 'source',
 'density_fit': 'source',
 'ao2mo': 'source',
 'dump_chk': 'source',
 'energy_nuc': 'source',
 'get_e_hf': 'source',
 'get_hcore': 'source',
 'get_ovlp': 'source',
 'nuc_grad_method': 'source',
 'Gradients': 'source',
 'set_frozen': 'source',
 'get_nmo': 'source',
 'get_nocc': 'source',
 'to_gpu': 'source',
 'sfx2c1e': 'source',
 'x2c': 'source',
 'x2c1e': 'source',
 'dump_flags :: returns NULL': 'source',
 'density_fit :: SCF': 'prose',
 'density_fit :: ADC': 'source',
 'density_fit :: DF-CAS': 'source',
 'density_fit :: not implemented': 'source',
 'ao2mo :: DF': 'source',
 'ao2mo :: not implemented': 'source',
 'ao2mo :: DFCASSCF': 'source',
 'dump_chk :: high-order CC': 'source',
 'dump_chk :: AGF2': 'source',
 'get_hcore :: DHF': 'source',
 'get_hcore :: DHF gradient': 'source',
 'get_hcore :: UCASCI': 'source',
 'get_hcore :: QMMM': 'source',
 'get_hcore :: X2C': 'source',
 'get_ovlp :: DHF': 'source',
 'get_ovlp :: DHF gradient': 'source',
 'get_ovlp :: X2C': 'source',
 'nuc_grad_method :: not implemented': 'source',
 'nuc_grad_method :: GCISD fails': 'source',
 'nuc_grad_method :: QMMM': 'source',
 'nuc_grad_method :: TDDFT': 'source',
 'nuc_grad_method :: state average': 'source',
 'nuc_grad_method :: solvent': 'source',
 'Gradients :: not implemented': 'source',
 'Gradients :: GCISD fails': 'source',
 'Gradients :: ROMP2 fails': 'source',
 'Gradients :: QMMM': 'source',
 'Gradients :: TDDFT': 'source',
 'Gradients :: state average': 'source',
 'get_nmo :: unrestricted': 'source',
 'get_nocc :: unrestricted': 'source',
 'to_gpu :: Mole': 'untested',
 'sfx2c1e :: not implemented': 'source',
 'x2c :: RDKS': 'untested',
 'x2c1e :: RDKS': 'untested',
 'x2c :: X2C': 'source',
 'x2c1e :: X2C': 'source'}

TESTS = {'Gradients': 'library(RPySCF)\n'
              'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
              '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
              '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
              'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
              'conditionMessage(e))\n'
              'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
              'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
              'else character(0) }\n'
              '\n'
              'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
              'chk <- function(obj, cls) {\n'
              '  g <- obj$Gradients(); stopifnot(inherits(g, cls), inherits(obj$nuc_grad_method(), cls))\n'
              '  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(colSums(x))) < 1e-5)\n'
              '}\n'
              'chk(cc_CCSD(mf)$run(), "pyscf.grad.ccsd.Gradients")\n'
              'chk(cc_UCCSD(umf)$run(), "pyscf.grad.uccsd.Gradients")\n'
              'chk(ci_UCISD(umf)$run(), "pyscf.grad.ucisd.Gradients")\n'
              'chk(mp_MP2(mf)$run(), "pyscf.grad.mp2.Gradients")\n',
 'Gradients :: GCISD fails': 'library(RPySCF)\n'
                             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                             '"sto-3g",\n'
                             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                             'conditionMessage(e))\n'
                             'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                             'reticulate::py_id(b))\n'
                             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                             'l[-seq_len(n0)] else character(0) }\n'
                             '\n'
                             'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                             'o <- ci_GCISD(mf)$run()\n'
                             'for (g in list(o$nuc_grad_method(), o$Gradients())) {\n'
                             '  stopifnot(inherits(g, "pyscf.grad.cisd.Gradients"), '
                             'nchar(errmsg(g$kernel())) > 0)\n'
                             '}\n',
 'Gradients :: not implemented': 'library(RPySCF)\n'
                                 'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                                 '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                                 '"sto-3g",\n'
                                 '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                                 'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                                 'conditionMessage(e))\n'
                                 'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                                 'reticulate::py_id(b))\n'
                                 'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                                 'l[-seq_len(n0)] else character(0) }\n'
                                 '\n'
                                 'mol <- h2o()\n'
                                 'for (o in list(tdscf_TDGHF(scf_GHF(mol)$run()), '
                                 'tdscf_TDGKS(dft_GKS(mol)$run())))\n'
                                 '  stopifnot(grepl("NotImplementedError", errmsg(o$Gradients())))\n',
 'Gradients :: QMMM': 'library(RPySCF)\n'
                      'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                      '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                      '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                      'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                      'conditionMessage(e))\n'
                      'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                      'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                      'l[-seq_len(n0)] else character(0) }\n'
                      '\n'
                      'mol <- h2o(); coords <- matrix(c(0, 0, 4, 0, 3, 0), 2, byrow = TRUE); q <- c(1, '
                      '-0.5)\n'
                      'g0 <- scf_RHF(mol)$run()$nuc_grad_method()$kernel()\n'
                      'mfq <- qmmm_mm_charge(scf_RHF(mol), coords, q)$run()\n'
                      'for (g in list(mfq$nuc_grad_method(), mfq$Gradients())) {\n'
                      '  stopifnot(any(grepl("QMMM", class(g))), inherits(g, "pyscf.grad.rhf.Gradients"))\n'
                      '  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(x - g0)) > '
                      '1e-4)\n'
                      '}\n',
 'Gradients :: ROMP2 fails': 'library(RPySCF)\n'
                             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                             '"sto-3g",\n'
                             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                             'conditionMessage(e))\n'
                             'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                             'reticulate::py_id(b))\n'
                             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                             'l[-seq_len(n0)] else character(0) }\n'
                             '\n'
                             'mol <- h2o(charge = 1, spin = 1); o <- mp_ROMP2(scf_ROHF(mol)$run())$run()\n'
                             'g <- o$Gradients(); stopifnot(inherits(g, "pyscf.grad.ump2.Gradients"), '
                             'nchar(errmsg(g$kernel())) > 0)\n'
                             'stopifnot(grepl("NotImplementedError", errmsg(o$nuc_grad_method())))\n',
 'Gradients :: state average': 'library(RPySCF)\n'
                               'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                               '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                               '"sto-3g",\n'
                               '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                               'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                               'conditionMessage(e))\n'
                               'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                               'reticulate::py_id(b))\n'
                               'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                               'l[-seq_len(n0)] else character(0) }\n'
                               '\n'
                               'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                               'mc <- mcscf_CASSCF(mf, 4, 4)$state_average_(c(0.5, 0.5))$run()\n'
                               'stopifnot(inherits(mc, "pyscf.mcscf.addons.StateAverageMCSCF"))\n'
                               'for (g in list(mc$nuc_grad_method(), mc$Gradients())) {\n'
                               '  stopifnot(inherits(g, "pyscf.grad.sacasscf.Gradients"))\n'
                               '  x0 <- g$kernel(state = 0L); x1 <- g$kernel(state = 1L)\n'
                               '  stopifnot(is.matrix(x0), all(dim(x0) == 3), max(abs(x0 - x1)) > 1e-4)\n'
                               '}\n',
 'Gradients :: TDDFT': 'library(RPySCF)\n'
                       'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                       '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                       '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                       'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                       'conditionMessage(e))\n'
                       'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                       'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                       'l[-seq_len(n0)] else character(0) }\n'
                       '\n'
                       'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                       'tdh <- tdscf_TDHF(mf)$run(); g <- tdh$Gradients()\n'
                       'stopifnot(inherits(g, "pyscf.grad.tdrhf.Gradients"))\n'
                       'x1 <- g$kernel(); x2 <- g$kernel(state = 2L)\n'
                       'stopifnot(is.matrix(x1), all(dim(x1) == 3), max(abs(x1 - x2)) > 1e-4)\n'
                       'tk <- tdscf_TDDFT(dft_RKS(mol)$run())$run(); gk <- tk$Gradients()\n'
                       'stopifnot(inherits(gk, "pyscf.grad.tdrks.Gradients"), all(dim(gk$kernel()) == 3))\n'
                       'tdf <- tdscf_TDA(scf_RHF(mol)$density_fit()$run())$run()\n'
                       'stopifnot(grepl("NotImplementedError", errmsg(tdf$Gradients())), '
                       'grepl("NotImplementedError", errmsg(tdf$nuc_grad_method())))\n',
 'ao2mo': 'library(RPySCF)\n'
          'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
          '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
          '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
          'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))\n'
          'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
          'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
          'character(0) }\n'
          '\n'
          'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
          'eris <- cc_CCSD(mf)$ao2mo()\n'
          'stopifnot(identical(dim(eris$ovov), c(5L, 2L, 5L, 2L)), identical(dim(eris$oooo), rep(5L, 4)), '
          'all(dim(eris$fock) == 7))\n'
          'eris <- cc_CCSD(mf, frozen = 1)$ao2mo()\n'
          'stopifnot(identical(dim(eris$ovov), c(4L, 2L, 4L, 2L)), ncol(eris$mo_coeff) == 6)\n'
          'mo <- mf$mo_coeff; mo[, c(5, 6)] <- mo[, c(6, 5)]\n'
          'e1 <- mp_MP2(mf)$ao2mo(); e2 <- mp_MP2(mf)$ao2mo(mo)\n'
          'stopifnot(!is.null(e1$ovov), max(abs(e2$mo_coeff - mo)) < 1e-12, max(abs(e1$ovov - e2$ovov)) > '
          '1e-3)\n'
          'eu <- cc_UCCSD(umf)$ao2mo(); stopifnot(!is.null(eu$OVOV), !is.null(eu$ovOV))\n'
          'eg <- cc_GCCSD(mf)$ao2mo(); stopifnot(identical(dim(eg$oovv), c(10L, 10L, 4L, 4L)))\n'
          'et <- cc_RCCSDT(mf)$ao2mo(); stopifnot(identical(dim(et$pppp), rep(7L, 4)), !is.null(et$fock))\n',
 'ao2mo :: DF': 'library(RPySCF)\n'
                'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                'conditionMessage(e))\n'
                'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
                'else character(0) }\n'
                '\n'
                'mol <- h2o(); mf <- scf_RHF(mol)$run(); C <- mf$mo_coeff\n'
                'dfo <- df_DF(mol); m <- dfo$ao2mo(C)\n'
                'stopifnot(is.matrix(m), all(dim(m) == 28), max(abs(m - t(m))) < 1e-10)\n'
                'exact <- pyscf_import("ao2mo")$kernel(mol, C)\n'
                'stopifnot(max(abs(m - exact)) < 0.05)\n'
                'm4 <- dfo$ao2mo(list(C, C, C, C), compact = FALSE)\n'
                'stopifnot(all(dim(m4) == 49))\n',
 'ao2mo :: DFCASSCF': 'library(RPySCF)\n'
                      'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                      '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                      '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                      'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                      'conditionMessage(e))\n'
                      'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                      'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                      'l[-seq_len(n0)] else character(0) }\n'
                      '\n'
                      'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                      'np <- reticulate::import("numpy", convert = TRUE)\n'
                      'mc <- mcscf_DFCASSCF(mf, 4, 4); e <- mc$ao2mo()\n'
                      'stopifnot(inherits(e$ppaa, "h5py._hl.dataset.Dataset"))\n'
                      'stopifnot(identical(dim(np$asarray(e$ppaa)), c(7L, 7L, 4L, 4L)), '
                      'identical(dim(np$asarray(e$papa)), c(7L, 4L, 7L, 4L)),\n'
                      '          all(dim(e$vhf_c) == 7), identical(dim(e$j_pc), c(7L, 3L)), '
                      'identical(dim(e$k_pc), c(7L, 3L)))\n'
                      'mo <- mf$mo_coeff; mo[, c(2, 7)] <- mo[, c(7, 2)]\n'
                      'e2 <- mc$ao2mo(mo); stopifnot(max(abs(e2$vhf_c - e$vhf_c)) > 1e-3)\n',
 'ao2mo :: not implemented': 'library(RPySCF)\n'
                             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                             '"sto-3g",\n'
                             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                             'conditionMessage(e))\n'
                             'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                             'reticulate::py_id(b))\n'
                             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                             'l[-seq_len(n0)] else character(0) }\n'
                             '\n'
                             'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                             'stopifnot(grepl("NotImplementedError", '
                             'errmsg(df_DF4C(mol)$ao2mo(mf$mo_coeff))))\n',
 'density_fit': 'library(RPySCF)\n'
                'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                'conditionMessage(e))\n'
                'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
                'else character(0) }\n'
                '\n'
                'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                'mymp <- mp_MP2(mf)$run(); d <- mymp$density_fit()\n'
                'stopifnot(inherits(d, "pyscf.mp.dfmp2.DFRMP2"), !same_obj(d, mymp), '
                '!reticulate::py_has_attr(mymp, "with_df"))\n'
                'd$run(); stopifnot(abs(d$e_corr - mymp$e_corr) < 2e-3)\n'
                'mycc <- cc_CCSD(mf); d <- mycc$density_fit(auxbasis = "weigend")\n'
                'stopifnot(inherits(d, "pyscf.cc.dfccsd.RCCSD"), d$with_df$auxbasis == "weigend", '
                '!same_obj(d, mycc))\n'
                'ucc <- cc_UCCSD(scf_UHF(mol)$run()); d <- ucc$density_fit()\n'
                'stopifnot(inherits(d, "pyscf.cc.dfuccsd.UCCSD"))\n'
                'mc <- mcscf_CASCI(mf, 4, 4); d <- mc$density_fit()\n'
                'stopifnot(any(grepl("DFCASCI", class(d))), !same_obj(d, mc), !any(grepl("DFCASCI", '
                'class(mc))))\n'
                'ag <- agf2_AGF2(mf); d <- ag$density_fit()\n'
                'stopifnot(inherits(d, "pyscf.agf2.dfragf2.DFRAGF2"), !same_obj(d, ag))\n',
 'density_fit :: ADC': 'library(RPySCF)\n'
                       'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                       '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                       '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                       'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                       'conditionMessage(e))\n'
                       'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                       'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                       'l[-seq_len(n0)] else character(0) }\n'
                       '\n'
                       'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                       'a <- adc_ADC(mf)\n'
                       'stopifnot(grepl("with_df", errmsg(a$density_fit())))\n'
                       'r <- a$density_fit(auxbasis = "weigend")\n'
                       'stopifnot(same_obj(r, a), a$with_df$auxbasis == "weigend", inherits(a$with_df, '
                       '"pyscf.df.df.DF"))\n'
                       'mfd <- scf_RHF(mol)$density_fit()$run(); a2 <- adc_ADC(mfd); r2 <- a2$density_fit()\n'
                       'stopifnot(same_obj(r2, a2), identical(a2$with_df$auxbasis, mfd$with_df$auxbasis))\n'
                       'ua <- adc_ADC(scf_UHF(mol)$run()); stopifnot(inherits(ua, "pyscf.adc.uadc.UADC"))\n'
                       'r3 <- ua$density_fit(auxbasis = "weigend"); stopifnot(same_obj(r3, ua), '
                       'ua$with_df$auxbasis == "weigend")\n',
 'density_fit :: DF-CAS': 'library(RPySCF)\n'
                          'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                          '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                          '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                          'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                          'conditionMessage(e))\n'
                          'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                          'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                          'l[-seq_len(n0)] else character(0) }\n'
                          '\n'
                          'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                          'for (mc in list(mcscf_DFCASCI(mf, 4, 4), mcscf_DFCASSCF(mf, 4, 4))) {\n'
                          '  aux0 <- mc$with_df$auxbasis\n'
                          '  stopifnot(same_obj(mc$density_fit(), mc))\n'
                          '  d <- mc$density_fit(auxbasis = "weigend")\n'
                          '  stopifnot(!same_obj(d, mc), d$with_df$auxbasis == "weigend", '
                          'identical(mc$with_df$auxbasis, aux0))\n'
                          '}\n',
 'density_fit :: not implemented': 'library(RPySCF)\n'
                                   'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                                   '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                                   '"sto-3g",\n'
                                   '        verbose = verbose, output = output, charge = charge, spin = '
                                   'spin)\n'
                                   'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = '
                                   'function(e) conditionMessage(e))\n'
                                   'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                                   'reticulate::py_id(b))\n'
                                   'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > '
                                   'n0) l[-seq_len(n0)] else character(0) }\n'
                                   '\n'
                                   'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
                                   'for (o in list(cc_GCCSD(mf), cc_QCISD(mf), cc_RCCSDT(mf), '
                                   'cc_UCCSDT(umf), ci_CISD(mf), ci_GCISD(mf), ci_UCISD(umf)))\n'
                                   '  stopifnot(grepl("NotImplementedError", errmsg(o$density_fit())))\n',
 'density_fit :: SCF': 'library(RPySCF)\n'
                       'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                       '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                       '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                       'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                       'conditionMessage(e))\n'
                       'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                       'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                       'l[-seq_len(n0)] else character(0) }\n'
                       '\n'
                       'mol <- h2o(); mf <- scf_RHF(mol)\n'
                       'd <- mf$density_fit()\n'
                       'stopifnot(!same_obj(d, mf), any(grepl("_DFHF", class(d))), '
                       '!reticulate::py_has_attr(mf, "with_df"))\n'
                       'd$run(); mf$run(); stopifnot(abs(d$e_tot - mf$e_tot) < 1e-3)\n'
                       'd2 <- mf$density_fit(auxbasis = "weigend", only_dfj = TRUE)\n'
                       'stopifnot(d2$with_df$auxbasis == "weigend", isTRUE(d2$only_dfj))\n'
                       'ks <- dft_UKS(mol); d3 <- ks$density_fit()\n'
                       'stopifnot(any(grepl("_DFHF", class(d3))), inherits(d3, "pyscf.dft.uks.UKS"), '
                       '!reticulate::py_has_attr(ks, "with_df"))\n',
 'dump_chk': 'library(RPySCF)\n'
             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
             'conditionMessage(e))\n'
             'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
             'character(0) }\n'
             '\n'
             'chk <- pyscf_import("lib.chkfile")\n'
             'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
             'mycc <- cc_CCSD(mf)$run(); f <- tempfile(fileext = ".h5"); mycc$chkfile <- f\n'
             'r <- mycc$dump_chk(); d <- chk$load(f, "ccsd")\n'
             'stopifnot(is.null(r), abs(d$e_corr - mycc$e_corr) < 1e-12, identical(dim(d$t2), dim(mycc$t2)), '
             'd$frozen == 0)\n'
             'mycc$chkfile <- NULL; stopifnot(same_obj(mycc$dump_chk(), mycc))\n'
             'myci <- ci_CISD(mf)$run(); f2 <- tempfile(fileext = ".h5"); myci$chkfile <- f2\n'
             'r <- myci$dump_chk(); d <- chk$load(f2, "cisd")\n'
             'stopifnot(is.null(r), abs(d$e_corr - myci$e_corr) < 1e-12, length(d$ci) == length(myci$ci))\n'
             'myci$chkfile <- NULL; stopifnot(same_obj(myci$dump_chk(), myci))\n',
 'dump_chk :: AGF2': 'library(RPySCF)\n'
                     'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                     '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                     '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                     'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                     'conditionMessage(e))\n'
                     'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                     'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                     'l[-seq_len(n0)] else character(0) }\n'
                     '\n'
                     'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                     'for (ag in list(agf2_AGF2(mf), agf2_AGF2(scf_UHF(mol)$run()))) {\n'
                     '  ag$max_cycle <- 2L; ag$run(); f <- tempfile(fileext = ".h5")\n'
                     '  r <- ag$dump_chk(chkfile = f); h5 <- reticulate::import("h5py")$File(f, "r"); keys '
                     '<- unlist(reticulate::import_builtins()$list(h5[["agf2"]]$keys())); h5$close()\n'
                     '  stopifnot(same_obj(r, ag), any(c("gf", "gfa") %in% keys), any(c("se", "sea") %in% '
                     'keys), all(c("mo_coeff", "mo_energy", "mo_occ") %in% keys))\n'
                     '  ag$chkfile <- NULL; stopifnot(same_obj(ag$dump_chk(), ag))\n'
                     '}\n',
 'dump_chk :: high-order CC': 'library(RPySCF)\n'
                              'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                              '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                              '"sto-3g",\n'
                              '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                              'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                              'conditionMessage(e))\n'
                              'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                              'reticulate::py_id(b))\n'
                              'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                              'l[-seq_len(n0)] else character(0) }\n'
                              '\n'
                              'chk <- pyscf_import("lib.chkfile")\n'
                              'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                              'for (o in list(cc_RCCSDT(mf), cc_UCCSDT(scf_UHF(mol)$run()))) {\n'
                              '  o$run(); f <- tempfile(fileext = ".h5"); o$chkfile <- f\n'
                              '  r <- o$dump_chk(); stopifnot(same_obj(r, o), file.exists(f))\n'
                              '  h5 <- reticulate::import("h5py")$File(f, "r"); keys <- '
                              'unlist(reticulate::import_builtins()$list(h5$keys())); h5$close()\n'
                              '  key <- keys[grepl("ccsdt", keys)][1]; d <- chk$load(f, key)\n'
                              '  stopifnot(abs(d$e_corr - o$e_corr) < 1e-12, !is.null(d$tamps), d$frozen == '
                              '0)\n'
                              '  o$chkfile <- NULL; stopifnot(same_obj(o$dump_chk(), o))\n'
                              '}\n',
 'dump_flags': 'library(RPySCF)\n'
               'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
               '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
               '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
               'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
               'conditionMessage(e))\n'
               'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
               'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
               'else character(0) }\n'
               '\n'
               'log <- tempfile(fileext = ".log"); mol <- h2o(4, log)\n'
               'mf <- scf_RHF(mol)$run()\n'
               'mycc <- cc_CCSD(mf); n0 <- length(readLines(log)); r <- mycc$dump_flags(); l <- '
               'new_lines(log, n0)\n'
               'stopifnot(same_obj(r, mycc), any(grepl("CCSD nocc = 5, nmo = 7", l, fixed = TRUE)), '
               'any(grepl("max_memory", l)))\n'
               'mymp <- mp_MP2(mf); n0 <- length(readLines(log)); r <- mymp$dump_flags(); l <- '
               'new_lines(log, n0)\n'
               'stopifnot(same_obj(r, mymp), any(grepl("nocc = 5, nmo = 7", l, fixed = TRUE)))\n'
               'mc <- mcscf_CASSCF(mf, 4, 4); n0 <- length(readLines(log)); r <- mc$dump_flags(); l <- '
               'new_lines(log, n0)\n'
               'stopifnot(same_obj(r, mc), any(grepl("CAS (2e+2e, 4o)", l, fixed = TRUE)), '
               'any(grepl("conv_tol", l)))\n'
               'g <- mf$nuc_grad_method(); n0 <- length(readLines(log)); r <- g$dump_flags(); l <- '
               'new_lines(log, n0)\n'
               'stopifnot(same_obj(r, g), any(grepl("unit = Eh/Bohr", l, fixed = TRUE)))\n'
               'dfo <- df_DF(mol); n0 <- length(readLines(log)); r <- dfo$dump_flags(); l <- new_lines(log, '
               'n0)\n'
               'stopifnot(same_obj(r, dfo), any(grepl("auxbasis", l)))\n'
               '# verbose 3: nothing is written\n'
               'log3 <- tempfile(fileext = ".log"); mf3 <- scf_RHF(h2o(3, log3))$run()\n'
               'cc3 <- cc_CCSD(mf3); n0 <- length(readLines(log3)); cc3$dump_flags()\n'
               'stopifnot(length(new_lines(log3, n0)) == 0)\n',
 'dump_flags :: returns NULL': 'library(RPySCF)\n'
                               'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                               '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                               '"sto-3g",\n'
                               '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                               'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                               'conditionMessage(e))\n'
                               'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                               'reticulate::py_id(b))\n'
                               'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                               'l[-seq_len(n0)] else character(0) }\n'
                               '\n'
                               'log <- tempfile(fileext = ".log"); mol <- h2o(4, log)\n'
                               'mf <- scf_RHF(mol)$run()\n'
                               'td <- tdscf_TDA(mf); n0 <- length(readLines(log)); r <- td$dump_flags(); l '
                               '<- new_lines(log, n0)\n'
                               'stopifnot(is.null(r), any(grepl("nstates = 3 singlet", l, fixed = TRUE)))\n'
                               'lb <- lo_Boys(mol, mf$mo_coeff[, 1:5]); n0 <- length(readLines(log)); r <- '
                               'lb$dump_flags(); l <- new_lines(log, n0)\n'
                               'stopifnot(is.null(r), any(grepl("conv_tol_grad", l, fixed = TRUE)))\n'
                               'mc <- mcscf_CASCI(mf, 4, 4)$run(); nv <- mrpt_NEVPT(mc)\n'
                               'n0 <- length(readLines(log)); r <- nv$dump_flags(); l <- new_lines(log, n0)\n'
                               'stopifnot(is.null(r), any(grepl("NEVPT2 (2e+2e, 4o)", l, fixed = TRUE)))\n'
                               'umc <- mcscf_UCASSCF(scf_UHF(mol)$run(), 4, 4); n0 <- '
                               'length(readLines(log)); r <- umc$dump_flags(); l <- new_lines(log, n0)\n'
                               'stopifnot(is.null(r), any(grepl("UHF-CASSCF flags", l, fixed = TRUE)))\n'
                               'log3 <- tempfile(fileext = ".log"); mf3 <- scf_RHF(h2o(3, log3))$run()\n'
                               'td3 <- tdscf_TDA(mf3); n0 <- length(readLines(log3)); td3$dump_flags()\n'
                               'stopifnot(length(new_lines(log3, n0)) == 0)\n',
 'energy_nuc': 'library(RPySCF)\n'
               'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
               '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
               '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
               'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
               'conditionMessage(e))\n'
               'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
               'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
               'else character(0) }\n'
               '\n'
               'mol <- h2o(); mf <- scf_RHF(mol)$run(); e <- mol$energy_nuc()\n'
               'stopifnot(is.numeric(mf$energy_nuc()), length(mf$energy_nuc()) == 1, abs(mf$energy_nuc() - '
               'e) < 1e-12, abs(e - 9.1882) < 1e-3)\n'
               'stopifnot(abs(dft_UKS(mol)$energy_nuc() - e) < 1e-12, abs(mcscf_CASCI(mf, 4, 4)$energy_nuc() '
               '- e) < 1e-12,\n'
               '          abs(agf2_AGF2(mf)$energy_nuc() - e) < 1e-12, abs(scf_DHF(mol)$energy_nuc() - e) < '
               '1e-12)\n',
 'get_e_hf': 'library(RPySCF)\n'
             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
             'conditionMessage(e))\n'
             'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
             'character(0) }\n'
             '\n'
             'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
             'stopifnot(abs(cc_CCSD(mf)$get_e_hf() - mf$e_tot) < 1e-10, abs(mp_MP2(mf)$get_e_hf() - '
             'mf$e_tot) < 1e-10,\n'
             '          abs(ci_UCISD(umf)$get_e_hf() - umf$e_tot) < 1e-10)\n'
             'mo <- mf$mo_coeff; mo[, c(5, 6)] <- mo[, c(6, 5)]\n'
             'e <- mp_MP2(mf)$get_e_hf(mo_coeff = mo)\n'
             'ref <- mf$energy_tot(dm = mf$make_rdm1(mo, mf$mo_occ))\n'
             'stopifnot(abs(e - ref) < 1e-10, e > mf$e_tot + 0.1)\n',
 'get_hcore': 'library(RPySCF)\n'
              'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
              '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
              '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
              'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
              'conditionMessage(e))\n'
              'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
              'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
              'else character(0) }\n'
              '\n'
              'mol <- h2o(); mf <- scf_RHF(mol)$run(); h0 <- mf$get_hcore()\n'
              'stopifnot(is.matrix(h0), all(dim(h0) == 7))\n'
              'stopifnot(max(abs(h0 - (mol$intor("int1e_kin") + mol$intor("int1e_nuc")))) < 1e-12)\n'
              'mc <- mcscf_CASCI(mf, 4, 4); stopifnot(max(abs(mc$get_hcore() - h0)) < 1e-12)\n'
              'mc2 <- mcscf_CASSCF(mf, 4, 4); stopifnot(max(abs(mc2$get_hcore() - h0)) < 1e-12)\n'
              'nv <- mrpt_NEVPT(mc$run()); stopifnot(max(abs(nv$get_hcore() - h0)) < 1e-12)\n',
 'get_hcore :: DHF': 'library(RPySCF)\n'
                     'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                     '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                     '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                     'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                     'conditionMessage(e))\n'
                     'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                     'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                     'l[-seq_len(n0)] else character(0) }\n'
                     '\n'
                     'mol <- h2o(); n <- 2 * mol$nao_2c()\n'
                     'for (o in list(scf_DHF(mol), dft_DKS(mol))) {\n'
                     '  h <- o$get_hcore()\n'
                     '  stopifnot(is.complex(h), all(dim(h) == n), max(Mod(h - Conj(t(h)))) < 1e-10)\n'
                     '}\n',
 'get_hcore :: DHF gradient': 'library(RPySCF)\n'
                              'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                              '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                              '"sto-3g",\n'
                              '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                              'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                              'conditionMessage(e))\n'
                              'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                              'reticulate::py_id(b))\n'
                              'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                              'l[-seq_len(n0)] else character(0) }\n'
                              '\n'
                              'mol <- h2o(); n <- 2 * mol$nao_2c()\n'
                              'g <- grad_DHF(scf_DHF(mol)$run()); h <- g$get_hcore()\n'
                              'stopifnot(is.complex(h), identical(dim(h), as.integer(c(3, n, n))))\n',
 'get_hcore :: QMMM': 'library(RPySCF)\n'
                      'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                      '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                      '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                      'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                      'conditionMessage(e))\n'
                      'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                      'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                      'l[-seq_len(n0)] else character(0) }\n'
                      '\n'
                      'mol <- h2o(); coords <- matrix(c(0, 0, 4, 0, 3, 0), 2, byrow = TRUE); q <- c(1, '
                      '-0.5)\n'
                      'h0 <- scf_RHF(mol)$get_hcore()\n'
                      'mfq <- qmmm_mm_charge(scf_RHF(mol), coords, q); h <- mfq$get_hcore()\n'
                      'R <- mfq$mm_mol$atom_coords()\n'
                      'v <- mol$intor("int1e_grids", hermi = 1L, grids = R)\n'
                      'ref <- h0 - q[1] * v[1, , ] - q[2] * v[2, , ]\n'
                      'stopifnot(is.matrix(h), max(abs(h - ref)) < 1e-10, max(abs(h - h0)) > 1e-3)\n'
                      'mfg <- qmmm_mm_charge(scf_RHF(mol), coords, q, radii = c(0.5, 0.5)); hg <- '
                      'mfg$get_hcore()\n'
                      'stopifnot(mfg$mm_mol$charge_model == "gaussian", max(abs(hg - h)) > 1e-8, max(abs(hg '
                      '- h0)) > 1e-3)\n',
 'get_hcore :: UCASCI': 'library(RPySCF)\n'
                        'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                        '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                        '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                        'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                        'conditionMessage(e))\n'
                        'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                        'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                        'l[-seq_len(n0)] else character(0) }\n'
                        '\n'
                        'mol <- h2o(); umf <- scf_UHF(mol)$run(); h0 <- umf$get_hcore()\n'
                        'for (mc in list(mcscf_UCASCI(umf, 4, 4), mcscf_UCASSCF(umf, 4, 4))) {\n'
                        '  h <- mc$get_hcore()\n'
                        '  stopifnot(is.list(h), length(h) == 2, max(abs(h[[1]] - h0)) < 1e-12, '
                        'max(abs(h[[2]] - h0)) < 1e-12)\n'
                        '}\n',
 'get_hcore :: X2C': 'library(RPySCF)\n'
                     'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                     '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                     '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                     'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                     'conditionMessage(e))\n'
                     'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                     'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                     'l[-seq_len(n0)] else character(0) }\n'
                     '\n'
                     'mol <- h2o(); n <- mol$nao_2c()\n'
                     'for (o in list(x2c_UHF(mol), x2c_UKS(mol))) {\n'
                     '  h <- o$get_hcore()\n'
                     '  stopifnot(is.complex(h), all(dim(h) == n), max(Mod(h - o$with_x2c$get_hcore())) < '
                     '1e-12)\n'
                     '}\n'
                     'stopifnot(grepl("zquatev", errmsg(x2c_RHF(mol))))\n',
 'get_nmo': 'library(RPySCF)\n'
            'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
            '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
            '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
            'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
            'conditionMessage(e))\n'
            'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
            'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
            'character(0) }\n'
            '\n'
            'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
            'for (o in list(cc_CCSD(mf), mp_MP2(mf), ci_CISD(mf))) { n <- o$get_nmo(); '
            'stopifnot(is.numeric(n), length(n) == 1, n == 7) }\n'
            'stopifnot(cc_CCSD(mf, frozen = 1)$get_nmo() == 6, mp_MP2(mf, frozen = list(0L, 6L))$get_nmo() '
            '== 5, cc_GCCSD(mf)$get_nmo() == 14)\n',
 'get_nmo :: unrestricted': 'library(RPySCF)\n'
                            'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                            '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                            '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                            'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                            'conditionMessage(e))\n'
                            'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                            'reticulate::py_id(b))\n'
                            'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                            'l[-seq_len(n0)] else character(0) }\n'
                            '\n'
                            'mol <- h2o(charge = 1, spin = 1); umf <- scf_UHF(mol)$run()\n'
                            'for (o in list(cc_UCCSD(umf), mp_UMP2(umf), ci_UCISD(umf), '
                            'mp_ROMP2(scf_ROHF(mol)$run()))) {\n'
                            '  n <- o$get_nmo(); stopifnot(is.list(n), length(n) == 2, n[[1]] == 7, n[[2]] '
                            '== 7)\n'
                            '}\n'
                            'n <- cc_UCCSD(umf, frozen = 1)$get_nmo(); stopifnot(n[[1]] == 6, n[[2]] == 6)\n',
 'get_nocc': 'library(RPySCF)\n'
             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
             'conditionMessage(e))\n'
             'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
             'character(0) }\n'
             '\n'
             'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
             'for (o in list(cc_CCSD(mf), mp_MP2(mf), ci_CISD(mf))) { n <- o$get_nocc(); '
             'stopifnot(is.numeric(n), length(n) == 1, n == 5) }\n'
             'stopifnot(cc_CCSD(mf, frozen = 1)$get_nocc() == 4, mp_MP2(mf, frozen = list(0L, '
             '6L))$get_nocc() == 4, cc_GCCSD(mf)$get_nocc() == 10)\n',
 'get_nocc :: unrestricted': 'library(RPySCF)\n'
                             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                             '"sto-3g",\n'
                             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                             'conditionMessage(e))\n'
                             'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                             'reticulate::py_id(b))\n'
                             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                             'l[-seq_len(n0)] else character(0) }\n'
                             '\n'
                             'mol <- h2o(charge = 1, spin = 1); umf <- scf_UHF(mol)$run()\n'
                             'for (o in list(cc_UCCSD(umf), mp_UMP2(umf), ci_UCISD(umf), '
                             'mp_ROMP2(scf_ROHF(mol)$run()))) {\n'
                             '  n <- o$get_nocc(); stopifnot(is.list(n), length(n) == 2, n[[1]] == 5, n[[2]] '
                             '== 4)\n'
                             '}\n'
                             'n <- cc_UCCSD(umf, frozen = 1)$get_nocc(); stopifnot(n[[1]] == 4, n[[2]] == '
                             '3)\n',
 'get_ovlp': 'library(RPySCF)\n'
             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
             'conditionMessage(e))\n'
             'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
             'character(0) }\n'
             '\n'
             'mol <- h2o(); ref <- -mol$intor("int1e_ipovlp", comp = 3L)\n'
             'for (mf in list(scf_RHF(mol)$run(), dft_UKS(mol)$run())) {\n'
             '  s <- mf$nuc_grad_method()$get_ovlp()\n'
             '  stopifnot(identical(dim(s), c(3L, 7L, 7L)), max(abs(s - ref)) < 1e-12)\n'
             '}\n',
 'get_ovlp :: DHF': 'library(RPySCF)\n'
                    'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                    '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                    '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                    'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                    'conditionMessage(e))\n'
                    'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                    'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                    'l[-seq_len(n0)] else character(0) }\n'
                    '\n'
                    'mol <- h2o(); n2 <- mol$nao_2c(); L <- 1:n2; S <- (n2 + 1):(2 * n2)\n'
                    'for (o in list(scf_DHF(mol), dft_DKS(mol))) {\n'
                    '  s <- o$get_ovlp()\n'
                    '  stopifnot(is.complex(s), all(dim(s) == 2 * n2), max(Mod(s[L, S])) == 0, max(Mod(s[S, '
                    'L])) == 0,\n'
                    '            max(Mod(s[L, L] - mol$intor("int1e_ovlp_spinor"))) < 1e-12)\n'
                    '  c2 <- pyscf_import("lib")$param$LIGHT_SPEED^2\n'
                    '  stopifnot(max(Mod(s[S, S] - mol$intor("int1e_kin_spinor") / (2 * c2))) < 1e-12)\n'
                    '}\n',
 'get_ovlp :: DHF gradient': 'library(RPySCF)\n'
                             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                             '"sto-3g",\n'
                             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                             'conditionMessage(e))\n'
                             'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                             'reticulate::py_id(b))\n'
                             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                             'l[-seq_len(n0)] else character(0) }\n'
                             '\n'
                             'mol <- h2o(); n <- 2 * mol$nao_2c()\n'
                             'g <- grad_DHF(scf_DHF(mol)$run()); s <- g$get_ovlp()\n'
                             'stopifnot(is.complex(s), identical(dim(s), as.integer(c(3, n, n))))\n',
 'get_ovlp :: X2C': 'library(RPySCF)\n'
                    'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                    '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                    '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                    'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                    'conditionMessage(e))\n'
                    'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                    'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                    'l[-seq_len(n0)] else character(0) }\n'
                    '\n'
                    'mol <- h2o(); n <- mol$nao_2c(); ref <- mol$intor_symmetric("int1e_ovlp_spinor")\n'
                    'for (o in list(x2c_UHF(mol), x2c_UKS(mol))) {\n'
                    '  s <- o$get_ovlp(); stopifnot(is.complex(s), all(dim(s) == n), max(Mod(s - ref)) < '
                    '1e-12)\n'
                    '}\n',
 'nuc_grad_method': 'library(RPySCF)\n'
                    'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                    '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                    '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                    'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                    'conditionMessage(e))\n'
                    'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                    'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                    'l[-seq_len(n0)] else character(0) }\n'
                    '\n'
                    'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
                    'chk <- function(obj, cls) {\n'
                    '  g <- obj$nuc_grad_method(); stopifnot(inherits(g, cls))\n'
                    '  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(colSums(x))) < '
                    '1e-5)\n'
                    '  stopifnot(inherits(obj$Gradients(), cls))\n'
                    '  x\n'
                    '}\n'
                    'chk(cc_CCSD(mf)$run(), "pyscf.grad.ccsd.Gradients")\n'
                    'chk(mp_MP2(mf)$run(), "pyscf.grad.mp2.Gradients")\n'
                    'chk(mp_UMP2(umf)$run(), "pyscf.grad.ump2.Gradients")\n'
                    'chk(mcscf_CASSCF(mf, 4, 4)$run(), "pyscf.grad.casscf.Gradients")\n'
                    'chk(mcscf_CASCI(mf, 4, 4)$run(), "pyscf.grad.casci.Gradients")\n'
                    'chk(ci_CISD(mf)$run(), "pyscf.grad.cisd.Gradients")\n',
 'nuc_grad_method :: GCISD fails': 'library(RPySCF)\n'
                                   'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                                   '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                                   '"sto-3g",\n'
                                   '        verbose = verbose, output = output, charge = charge, spin = '
                                   'spin)\n'
                                   'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = '
                                   'function(e) conditionMessage(e))\n'
                                   'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                                   'reticulate::py_id(b))\n'
                                   'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > '
                                   'n0) l[-seq_len(n0)] else character(0) }\n'
                                   '\n'
                                   'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                                   'o <- ci_GCISD(mf)$run()\n'
                                   'for (g in list(o$nuc_grad_method(), o$Gradients())) {\n'
                                   '  stopifnot(inherits(g, "pyscf.grad.cisd.Gradients"), '
                                   'nchar(errmsg(g$kernel())) > 0)\n'
                                   '}\n',
 'nuc_grad_method :: not implemented': 'library(RPySCF)\n'
                                       'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                                       '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                                       '"sto-3g",\n'
                                       '        verbose = verbose, output = output, charge = charge, spin = '
                                       'spin)\n'
                                       'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = '
                                       'function(e) conditionMessage(e))\n'
                                       'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                                       'reticulate::py_id(b))\n'
                                       'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) '
                                       '> n0) l[-seq_len(n0)] else character(0) }\n'
                                       '\n'
                                       'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
                                       'gmf <- scf_GHF(mol)$run(); rmf <- scf_ROHF(mol)$run()\n'
                                       'objs <- list(cc_GCCSD(mf), cc_QCISD(mf), cc_RCCSDT(mf), '
                                       'cc_UCCSDT(umf), mcscf_DFCASCI(mf, 4, 4),\n'
                                       '             mcscf_UCASSCF(umf, 4, 4), mp_GMP2(mf), mp_ROMP2(rmf), '
                                       'tdscf_TDGHF(gmf), tdscf_TDGKS(dft_GKS(mol)$run()))\n'
                                       'for (o in objs) stopifnot(grepl("NotImplementedError", '
                                       'errmsg(o$nuc_grad_method())))\n',
 'nuc_grad_method :: QMMM': 'library(RPySCF)\n'
                            'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                            '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                            '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                            'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                            'conditionMessage(e))\n'
                            'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                            'reticulate::py_id(b))\n'
                            'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                            'l[-seq_len(n0)] else character(0) }\n'
                            '\n'
                            'mol <- h2o(); coords <- matrix(c(0, 0, 4, 0, 3, 0), 2, byrow = TRUE); q <- c(1, '
                            '-0.5)\n'
                            'g0 <- scf_RHF(mol)$run()$nuc_grad_method()$kernel()\n'
                            'mfq <- qmmm_mm_charge(scf_RHF(mol), coords, q)$run()\n'
                            'for (g in list(mfq$nuc_grad_method(), mfq$Gradients())) {\n'
                            '  stopifnot(any(grepl("QMMM", class(g))), inherits(g, '
                            '"pyscf.grad.rhf.Gradients"))\n'
                            '  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(x - g0)) > '
                            '1e-4)\n'
                            '}\n',
 'nuc_grad_method :: state average': 'library(RPySCF)\n'
                                     'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                                     '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                                     '"sto-3g",\n'
                                     '        verbose = verbose, output = output, charge = charge, spin = '
                                     'spin)\n'
                                     'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = '
                                     'function(e) conditionMessage(e))\n'
                                     'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                                     'reticulate::py_id(b))\n'
                                     'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > '
                                     'n0) l[-seq_len(n0)] else character(0) }\n'
                                     '\n'
                                     'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                                     'mc <- mcscf_CASSCF(mf, 4, 4)$state_average_(c(0.5, 0.5))$run()\n'
                                     'stopifnot(inherits(mc, "pyscf.mcscf.addons.StateAverageMCSCF"))\n'
                                     'for (g in list(mc$nuc_grad_method(), mc$Gradients())) {\n'
                                     '  stopifnot(inherits(g, "pyscf.grad.sacasscf.Gradients"))\n'
                                     '  x0 <- g$kernel(state = 0L); x1 <- g$kernel(state = 1L)\n'
                                     '  stopifnot(is.matrix(x0), all(dim(x0) == 3), max(abs(x0 - x1)) > '
                                     '1e-4)\n'
                                     '}\n',
 'nuc_grad_method :: solvent': 'library(RPySCF)\n'
                               'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                               '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                               '"sto-3g",\n'
                               '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                               'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                               'conditionMessage(e))\n'
                               'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                               'reticulate::py_id(b))\n'
                               'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                               'l[-seq_len(n0)] else character(0) }\n'
                               '\n'
                               'mol <- h2o(); g0 <- scf_RHF(mol)$run()$nuc_grad_method()$kernel()\n'
                               'for (mf in list(solvent_PCM(scf_RHF(mol))$run(), dft_RKS(mol)$PCM()$run())) '
                               '{\n'
                               '  g <- mf$nuc_grad_method(); stopifnot(any(grepl("Solvent", class(g))))\n'
                               '  x <- g$kernel(); stopifnot(is.matrix(x), all(dim(x) == 3), max(abs(x - '
                               'g0)) > 1e-5)\n'
                               '}\n'
                               'smd <- solvent_SMD(scf_RHF(mol)); m <- errmsg(smd$run())\n'
                               'if (nchar(m) > 0) stopifnot(grepl("SMD module is not available", m)) else '
                               'stopifnot(all(dim(smd$nuc_grad_method()$kernel()) == 3))\n',
 'nuc_grad_method :: TDDFT': 'library(RPySCF)\n'
                             'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                             '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                             '"sto-3g",\n'
                             '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                             'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                             'conditionMessage(e))\n'
                             'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                             'reticulate::py_id(b))\n'
                             'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                             'l[-seq_len(n0)] else character(0) }\n'
                             '\n'
                             'mol <- h2o(); mf <- scf_RHF(mol)$run()\n'
                             'td <- tdscf_TDA(mf)$run()\n'
                             'g <- td$nuc_grad_method(); stopifnot(inherits(g, '
                             '"pyscf.grad.tdrhf.Gradients"), inherits(td$Gradients(), '
                             '"pyscf.grad.tdrhf.Gradients"))\n'
                             'x1 <- g$kernel(); x1b <- g$kernel(state = 1L); x2 <- g$kernel(state = 2L)\n'
                             'stopifnot(is.matrix(x1), all(dim(x1) == 3), max(abs(x1 - x1b)) < 1e-8, '
                             'max(abs(x1 - x2)) > 1e-4)\n'
                             'tu <- tdscf_TDDFT(dft_UKS(mol)$run())$run(); gu <- tu$nuc_grad_method()\n'
                             'stopifnot(inherits(gu, "pyscf.grad.tduks.Gradients"), all(dim(gu$kernel()) == '
                             '3))\n'
                             'tdf <- tdscf_TDA(scf_RHF(mol)$density_fit()$run())$run()\n'
                             'stopifnot(grepl("NotImplementedError", errmsg(tdf$Gradients())), '
                             'grepl("NotImplementedError", errmsg(tdf$nuc_grad_method())))\n',
 'set_frozen': 'library(RPySCF)\n'
               'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
               '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
               '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
               'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
               'conditionMessage(e))\n'
               'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
               'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
               'else character(0) }\n'
               '\n'
               'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
               'mycc <- cc_CCSD(mf); r <- mycc$set_frozen(); stopifnot(same_obj(r, mycc), mycc$frozen == 1, '
               'mycc$get_nmo() == 6)\n'
               'g <- cc_GCCSD(mf); g$set_frozen(); stopifnot(g$frozen == 2)\n'
               'td <- tdscf_TDA(mf); stopifnot(same_obj(td$set_frozen(), td), td$frozen == 1)\n'
               'm <- mp_MP2(mf); m$set_frozen(method = "window", window = c(-5, 5))\n'
               'stopifnot(identical(as.integer(unlist(m$frozen)), 0L))\n'
               'u <- mp_UMP2(umf); u$set_frozen(method = "window", window = c(-5, 0.7))\n'
               'fr <- u$frozen; stopifnot(is.list(fr), length(fr) == 2)\n'
               'e <- umf$mo_energy; stopifnot(identical(as.integer(unlist(fr[[1]])), as.integer(which(e[1, ] '
               '< -5 | e[1, ] > 0.7) - 1)))\n',
 'sfx2c1e': 'library(RPySCF)\n'
            'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
            '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
            '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
            'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
            'conditionMessage(e))\n'
            'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
            'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
            'character(0) }\n'
            '\n'
            'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
            'for (m in c("sfx2c1e", "x2c", "x2c1e")) for (mc in list(mcscf_CASCI(mf, 4, 4), '
            'mcscf_UCASCI(umf, 4, 4), mcscf_CASSCF(mf, 4, 4))) {\n'
            '  r <- mc[[m]]()\n'
            '  stopifnot(same_obj(r, mc), any(grepl("SFX2C1E", class(mc[["_scf"]]))), '
            'isTRUE(mc[["_scf"]]$converged),\n'
            '            max(abs(unlist(mc$mo_coeff) - unlist(mc[["_scf"]]$mo_coeff))) < 1e-12, '
            'mc[["_scf"]]$e_tot < mf$e_tot - 1e-3)\n'
            '}\n'
            'stopifnot(!any(grepl("SFX2C1E", class(mf))))\n',
 'sfx2c1e :: not implemented': 'library(RPySCF)\n'
                               'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                               '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = '
                               '"sto-3g",\n'
                               '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                               'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                               'conditionMessage(e))\n'
                               'same_obj <- function(a, b) identical(reticulate::py_id(a), '
                               'reticulate::py_id(b))\n'
                               'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                               'l[-seq_len(n0)] else character(0) }\n'
                               '\n'
                               'mol <- h2o()\n'
                               'stopifnot(grepl("NotImplementedError", errmsg(scf_DHF(mol)$sfx2c1e())), '
                               'grepl("NotImplementedError", errmsg(x2c_UHF(mol)$sfx2c1e())),\n'
                               '          grepl("NotImplementedError", errmsg(x2c_UKS(mol)$sfx2c1e())))\n',
 'to_gpu': 'library(RPySCF)\n'
           'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
           '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
           '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
           'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))\n'
           'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
           'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
           'character(0) }\n'
           '\n'
           'mol <- h2o()\n'
           'for (o in list(x2c_UKS(mol), tdscf_TDGHF(scf_GHF(mol)$run()), tdscf_TDGKS(dft_GKS(mol)$run())))\n'
           '  stopifnot(grepl("NotImplementedError", errmsg(o$to_gpu())))\n',
 'to_gpu :: Mole': 'library(RPySCF)\n'
                   'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                   '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                   '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                   'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                   'conditionMessage(e))\n'
                   'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                   'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) '
                   'l[-seq_len(n0)] else character(0) }\n'
                   '\n'
                   'mm <- qmmm_create_mm_mol(matrix(c(0, 0, 4, 0, 3, 0), 2, byrow = TRUE), c(1, -0.5))\n'
                   'stopifnot(inherits(mm, "pyscf.qmmm.mm_mole.Mole"))\n'
                   'has_gpu <- reticulate::py_module_available("gpu4pyscf")\n'
                   'if (!has_gpu) stopifnot(grepl("gpu4pyscf", errmsg(mm$to_gpu())))\n',
 'x2c': 'library(RPySCF)\n'
        'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
        '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
        '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
        'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))\n'
        'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
        'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
        'character(0) }\n'
        '\n'
        'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
        'for (m in c("sfx2c1e", "x2c", "x2c1e")) for (mc in list(mcscf_CASCI(mf, 4, 4), mcscf_UCASCI(umf, 4, '
        '4), mcscf_CASSCF(mf, 4, 4))) {\n'
        '  r <- mc[[m]]()\n'
        '  stopifnot(same_obj(r, mc), any(grepl("SFX2C1E", class(mc[["_scf"]]))), '
        'isTRUE(mc[["_scf"]]$converged),\n'
        '            max(abs(unlist(mc$mo_coeff) - unlist(mc[["_scf"]]$mo_coeff))) < 1e-12, '
        'mc[["_scf"]]$e_tot < mf$e_tot - 1e-3)\n'
        '}\n'
        'stopifnot(!any(grepl("SFX2C1E", class(mf))))\n',
 'x2c1e': 'library(RPySCF)\n'
          'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
          '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
          '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
          'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))\n'
          'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
          'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] else '
          'character(0) }\n'
          '\n'
          'mol <- h2o(); mf <- scf_RHF(mol)$run(); umf <- scf_UHF(mol)$run()\n'
          'for (m in c("sfx2c1e", "x2c", "x2c1e")) for (mc in list(mcscf_CASCI(mf, 4, 4), mcscf_UCASCI(umf, '
          '4, 4), mcscf_CASSCF(mf, 4, 4))) {\n'
          '  r <- mc[[m]]()\n'
          '  stopifnot(same_obj(r, mc), any(grepl("SFX2C1E", class(mc[["_scf"]]))), '
          'isTRUE(mc[["_scf"]]$converged),\n'
          '            max(abs(unlist(mc$mo_coeff) - unlist(mc[["_scf"]]$mo_coeff))) < 1e-12, '
          'mc[["_scf"]]$e_tot < mf$e_tot - 1e-3)\n'
          '}\n'
          'stopifnot(!any(grepl("SFX2C1E", class(mf))))\n',
 'x2c1e :: RDKS': 'library(RPySCF)\n'
                  'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                  '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                  '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                  'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                  'conditionMessage(e))\n'
                  'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                  'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
                  'else character(0) }\n'
                  '\n'
                  'mol <- h2o()\n'
                  'if (!reticulate::py_module_available("zquatev")) stopifnot(grepl("zquatev", '
                  'errmsg(dft_RDKS(mol))), grepl("zquatev", errmsg(x2c_RKS(mol)))) else {\n'
                  '  o <- dft_RDKS(mol); o$xc <- "PBE"; x <- o$x2c(); stopifnot(inherits(x, '
                  '"pyscf.x2c.dft.RKS"), !same_obj(x, o), x$xc == "PBE")\n'
                  '}\n',
 'x2c1e :: X2C': 'library(RPySCF)\n'
                 'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                 '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                 '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                 'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                 'conditionMessage(e))\n'
                 'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                 'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
                 'else character(0) }\n'
                 '\n'
                 'mol <- h2o()\n'
                 'for (o in list(x2c_UHF(mol), x2c_UKS(mol))) stopifnot(same_obj(o$x2c(), o), '
                 'same_obj(o$x2c1e(), o))\n',
 'x2c :: RDKS': 'library(RPySCF)\n'
                'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
                '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
                '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
                'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
                'conditionMessage(e))\n'
                'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
                'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
                'else character(0) }\n'
                '\n'
                'mol <- h2o()\n'
                'if (!reticulate::py_module_available("zquatev")) stopifnot(grepl("zquatev", '
                'errmsg(dft_RDKS(mol))), grepl("zquatev", errmsg(x2c_RKS(mol)))) else {\n'
                '  o <- dft_RDKS(mol); o$xc <- "PBE"; x <- o$x2c(); stopifnot(inherits(x, '
                '"pyscf.x2c.dft.RKS"), !same_obj(x, o), x$xc == "PBE")\n'
                '}\n',
 'x2c :: X2C': 'library(RPySCF)\n'
               'h2o <- function(verbose = 0, output = NULL, charge = 0, spin = 0)\n'
               '  gto_M(atom = "O 0 0 0; H 0 0.757 0.587; H 0 -0.757 0.587", basis = "sto-3g",\n'
               '        verbose = verbose, output = output, charge = charge, spin = spin)\n'
               'errmsg <- function(expr) tryCatch({ force(expr); "" }, error = function(e) '
               'conditionMessage(e))\n'
               'same_obj <- function(a, b) identical(reticulate::py_id(a), reticulate::py_id(b))\n'
               'new_lines <- function(log, n0) { l <- readLines(log); if (length(l) > n0) l[-seq_len(n0)] '
               'else character(0) }\n'
               '\n'
               'mol <- h2o()\n'
               'for (o in list(x2c_UHF(mol), x2c_UKS(mol))) stopifnot(same_obj(o$x2c(), o), '
               'same_obj(o$x2c1e(), o))\n'}

UNTESTED = {'x2c :: RDKS': 'dft_RDKS (and x2c_RKS) objects cannot be built without the optional zquatev library, which '
                'is not installed and may not be installed in the shared environment; the test only checks '
                'that the zquatev error is raised. The returned-object claim rests on the source.',
 'x2c1e :: RDKS': 'same as x2c :: RDKS (same function, pyscf.dft.dks.RDKS.x2c1e); only the zquatev '
                  'requirement is tested.',
 'to_gpu :: Mole': 'needs gpu4pyscf and a CUDA GPU (neither available); the test only checks the error '
                   'raised when gpu4pyscf is missing.'}
