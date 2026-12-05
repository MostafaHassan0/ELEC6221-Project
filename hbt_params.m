function P = hbt_params()
% HBT_PARAMS  Material and structure parameters used in the report (300 K).
% Material values: Ioffe NSM database [ioffe]; band offset: Forrest et al. [forrest1984].
% All energies in eV, lengths in nm, densities in cm^-3.

P.kT   = 0.02585;          % thermal energy at 300 K (eV)
P.q    = 1.602e-19;        % C
P.eps0 = 8.854e-14;        % F/cm

% --- In0.53Ga0.47As (lattice matched to InP) ---
P.GA.Eg  = 0.75;   P.GA.chi = 4.50;  P.GA.epsr = 13.9;
P.GA.Nc  = 2.1e17; P.GA.Nv  = 7.7e18;

% --- InP ---
P.IP.Eg  = 1.344;  P.IP.epsr = 12.5;
P.IP.Nc  = 5.7e17; P.IP.Nv  = 1.1e19;

% Conduction-band offset: dEc = 0.39*dEg (Forrest et al.), same rule for InGaAsP/InP
P.dEg = P.IP.Eg - P.GA.Eg;           % 0.594 eV
P.dEc = 0.39*P.dEg;                  % ~0.23 eV
P.IP.chi = P.GA.chi - P.dEc;         % affinity of InP placed so that dEc is right

% --- Layer stack (after Chau et al., IPRM 1992, Fig. 1) ---
% name, thickness (nm), Nd (cm^-3), Na (cm^-3), material code
% material code: 0 = InGaAs, 1 = InP, 'C' = collector (depends on design)
P.layers = {
  'n+ InP emitter contact', 50,  1.6e19, 0,    1
  'n InP emitter',          70,  5e17,   0,    1
  'i InGaAs spacer',        10,  1e15,   0,    0
  'p+ InGaAs base',         50,  0,      1e19, 0
  'n- collector',          300,  5e16,   0,    'C'
  'n+ InGaAs subcollector',100,  2e19,   0,    0 };

P.Wc = 300;   % collector thickness (nm)
P.wg = 150;   % graded InGaAsP thickness in design F (nm)
end
