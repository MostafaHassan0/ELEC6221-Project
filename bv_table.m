% BV_TABLE  Table III of the report: BVCBO and BVCEO of Designs A, E and F.
% The field comes from hbt_bands.m (the Poisson solution of Section III) at each VCB.
% Ionisation model (Section IV, Appendix I): critical-field form of the Junction Simulator,
%   alpha = A E^7,  A = 8 q 1e16 / (eps Ec16^8),
% with Ec16 = 280 kV/cm for InGaAs and 500 kV/cm for InP (critical field of a
% one-sided junction doped to 1e16 cm^-3). Inside the grade of Design F, Ec16 and
% eps are taken between the two by the local composition u.
% BVCBO: integral of alpha across the collector = 1.  BVCEO: integral = 1/(beta+1).
P = hbt_params();
Ec16 = [2.8e5 5.0e5];                 % InGaAs, InP (V/cm)
beta = 50;
if ~exist('xcut', 'var'), xcut = 10; end   % nm left out next to the n+ subcollector (Section IV)
VBE = 0.70;
Vs = [0:0.25:10, 10.5:0.5:20];
designs = {'A', 'E', 'F'};
fprintf('Design  BVCBO (V)  peak field at BVCBO (kV/cm)  BVCEO (V), beta = %d\n', beta);
for k = 1:3
    I = zeros(size(Vs)); Epk = I;
    for n = 1:numel(Vs)
        S = hbt_bands(designs{k}, VBE, Vs(n), P);
        in = S.x >= 0 & S.x <= P.Wc - xcut & ~isnan(S.F);
        u = S.u(in);
        Ecr = Ec16(1) + u*(Ec16(2) - Ec16(1));
        epsv = P.eps0*(P.GA.epsr + u*(P.IP.epsr - P.GA.epsr));
        A = 8*P.q*1e16./(epsv.*Ecr.^8);
        E = abs(S.F(in));
        I(n) = trapz(S.x(in)*1e-7, A.*E.^7);
        Epk(n) = max(E);
    end
    BVCBO = interp1(log(I), Vs, 0);
    BVCEO = interp1(log(I), Vs, log(1/(beta + 1)));
    fprintf('%s       %5.1f      %5.0f                        %4.1f\n', designs{k}, BVCBO, ...
            interp1(Vs, Epk, BVCBO)/1e3, BVCEO);
end
