# ELEC6221-Project [![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=MostafaHassan0/ELEC6221-Project)
## InP/InGaAs SHBT vs DHBT

hbt_params.m         material parameters and layer stack (function)

hbt_bands.m          1-D Poisson solver, Boltzmann statistics (function)

fig_bc_junction.m    Fig. 1 and Table II

grade_composition.m  Table B1

bv_table.m           Table III (breakdown voltages)

kirk_grade_check.m   Section V-B and Table K1

fig_bc_field.m       Fig. 2

fig_kirk_grade.m     Fig. 4

fig_structures.m     Fig. G1

hbt_params.m holds the material parameters and the layer stack. hbt_bands.m solves (2) for one design at one bias.<br>fig_bc_junction.m draws Fig. 1 and prints Table II, grade_composition.m prints Table B1, bv_table.m computes Table III, kirk_grade_check.m runs the check of Section V-B, fig_bc_field.m draws Fig. 2, fig_kirk_grade.m draws Fig. 4 and fig_structures.m draws Fig. G1.

## References

[1] H.-F. Chau, D. Pavlidis, J. Hu, and K. Tomizawa, "Analysis of InP/InGaAs single and double heterostructure bipolar transistors for simultaneous high speed and high breakdown operation," in Proc. 4th Int. Conf. Indium Phosphide and Related Materials (IPRM), Newport, RI, USA, 1992, pp. 410–413, doi: 10.1109/ICIPRM.1992.235577.

[2] H.-F. Chau, D. Pavlidis, J. Hu, and K. Tomizawa, "Breakdown-speed considerations in InP/InGaAs single- and double-heterostructure bipolar transistors," IEEE Trans. Electron Devices, vol. 40, no. 1, pp. 2–8, Jan. 1993, doi: 10.1109/16.249416.

[3] Ioffe Institute, "New semiconductor materials: Characteristics and properties." [Online]. Available: http://www.ioffe.ru/SVA/NSM/Semicond/

[4] S. R. Forrest, P. H. Schmidt, R. B. Wilson, and M. L. Kaplan, "Relationship between the conduction-band discontinuities and band-gap differences of InGaAsP/InP heterojunctions," Appl. Phys. Lett., vol. 45, no. 11, pp. 1199–1201, 1984, doi: 10.1063/1.95096.

[5] R. E. Nahory, M. A. Pollack, W. D. Johnston Jr., and R. L. Barns, "Band gap versus composition and demonstration of Vegard's law for In1−xGaxAsyP1−y lattice matched to InP," Appl. Phys. Lett., vol. 33, no. 7, pp. 659–661, 1978, doi: 10.1063/1.90455.

[6] R. S. Muller, T. I. Kamins, and M. Chan, Device Electronics for Integrated Circuits, 3rd ed. New York, NY, USA: Wiley, 2003. [Online]. Available: Wiley

[7] P. Valizadeh, "ELEC 6221 Solid State Devices: Lecture notes," Concordia University, Montreal, QC, Canada, Fall 2026.

[8] M. Hassan, "MATLAB Junction Simulator," GitHub repository, 2026. [Online]. Available: https://github.com/MostafaHassan0/MATLAB---Junction-Simulator

[9] J. S. Ng, C. H. Tan, J. P. R. David, G. Hill, and G. J. Rees, "Field dependence of impact ionization coefficients in In0.53Ga0.47As," IEEE Trans. Electron Devices, vol. 50, no. 4, pp. 901–905, Apr. 2003, doi: 10.1109/TED.2003.812492.

[10] L. W. Cook, G. E. Bulman, and G. E. Stillman, "Electron and hole impact ionization coefficients in InP determined by photomultiplication measurements," Appl. Phys. Lett., vol. 40, no. 7, pp. 589–591, 1982, doi: 10.1063/1.93190.

[11] H.-F. Chau, J. Hu, D. Pavlidis, and K. Tomizawa, "Breakdown-speed considerations in AlGaAs/GaAs heterojunction bipolar transistors with special collector designs," IEEE Trans. Electron Devices, vol. 39, no. 12, pp. 2711–2719, Dec. 1992, doi: 10.1109/16.168753.

[12] K. Kurishima, H. Nakajima, T. Kobayashi, Y. Matsuoka, and T. Ishibashi, "Fabrication and characterization of high-performance InP/InGaAs double-heterojunction bipolar transistors," IEEE Trans. Electron Devices, vol. 41, no. 8, pp. 1319–1326, Aug. 1994, doi: 10.1109/16.297724.

[13] C. R. Bolognesi, N. Matine, R. W. Dvorak, X. G. Xu, J. Hu, and S. P. Watkins, "Non-blocking collector InP/GaAs0.51Sb0.49/InP double heterojunction bipolar transistors with a staggered lineup base-collector junction," IEEE Electron Device Lett., vol. 20, no. 4, pp. 155–157, Apr. 1999, doi: 10.1109/55.753751.

[14] M. W. Dvorak, C. R. Bolognesi, O. J. Pitts, and S. P. Watkins, "300 GHz InP/GaAsSb/InP double HBTs with high current capability and BVCEO > 6 V," IEEE Electron Device Lett., vol. 22, no. 8, pp. 361–363, Aug. 2001, doi: 10.1109/55.936343.
