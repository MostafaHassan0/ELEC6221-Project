function S = hbt_bands(design, VBE, VCB, P)
% HBT_BANDS  1-D Poisson solution of the InP/InGaAs HBT stack at a given bias.
%
%   S = hbt_bands(design, VBE, VCB)   design = 'A' (SHBT, n- InGaAs collector)
%                                              'E' (abrupt DHBT, n- InP collector)
%                                              'F' (DHBT, parabolically graded InGaAsP then InP)
%
% Assumptions (Section III of the report):
%  * The base hole quasi-Fermi level is the energy reference (EFp = 0 in emitter and base).
%  * The electron quasi-Fermi level is +VBE in the emitter, spacer and base; both
%    quasi-Fermi levels are -VCB in the collector and subcollector.
%  * Minority carriers are left out of Poisson's equation: electrons in the p+ base and
%    holes on the collector side (low current, so no Kirk effect).
%  * Boltzmann statistics for both carriers, n = Nc exp((EFn - Ec)/kT) and
%    p = Nv exp((Ev - EFp)/kT), eq. (D1) of the report.
%  * Ec = -psi - chi(x), Ev = Ec - Eg(x); the band offset sits entirely in chi(x).
%
% Output S has fields x (nm, 0 = base/collector junction), Ec, Ev, EFn, EFp (eV),
% F (electric field, V/cm), and the material fraction u (0 = InGaAs, 1 = InP).

if nargin < 4, P = hbt_params(); end
kT = P.kT; q = P.q;

% ---------------- grid and doping ----------------
L  = P.layers;
th = cell2mat(L(:,2));
xb = [0; cumsum(th)];                 % layer boundaries (nm)
iBC = find(strcmp(L(:,1), 'n- collector'));
x0 = xb(iBC);                         % base/collector junction
dx = 0.1;                             % nm
x  = (0:dx:xb(end))';
N  = numel(x);
Nd = zeros(N,1); Na = Nd; u = Nd; side = Nd; base = Nd;   % side: 0 = emitter/base, 1 = collector
for k = 1:size(L,1)
    in = x >= xb(k) & x < xb(k+1);
    if k == size(L,1), in = x >= xb(k); end
    Nd(in) = L{k,3}; Na(in) = L{k,4};
    m = L{k,5};
    if ischar(m)                      % collector: depends on design
        xc = x(in) - x0;
        switch upper(design)
            case 'A', u(in) = 0;
            case 'E', u(in) = 1;
            case 'F'
                g = min(xc / P.wg, 1);
                u(in) = 1 - (1 - g).^2; % parabolic grade, flat (InP) after wg
            otherwise, error('design must be A, E or F');
        end
    else
        u(in) = m;
    end
    if k >= iBC, side(in) = 1; end
    if Na(find(in,1)) > 0, base(in) = 1; end
end

% ---------------- material along x ----------------
GA = P.GA; IP = P.IP;
Eg   = GA.Eg  + u*P.dEg;
chi  = GA.chi - u*P.dEc;
epsr = GA.epsr + u*(IP.epsr - GA.epsr);
Nc   = exp(log(GA.Nc) + u*(log(IP.Nc) - log(GA.Nc)));
Nv   = exp(log(GA.Nv) + u*(log(IP.Nv) - log(GA.Nv)));
eps  = epsr*P.eps0;                    % F/cm

EFn = VBE*(side == 0) - VCB*(side == 1);
EFp = -VCB*(side == 1);             % collector side sits at the collector Fermi level

% Boltzmann occupation: n/Nc = exp(eta) and p/Nv = exp(eta), with eta in units of kT
% (eta is capped at 100 only to stop overflow in the first Newton steps at high VCB)
B = @(e) exp(min(e, 100));

% ---------------- initial guess: local neutrality ----------------
% (vectorised bisection: the net charge falls monotonically as psi rises)
rhof = @(p) (1 - side).*Nv.*B((-p - chi - Eg - EFp)/kT) ...
          - (1 - base).*Nc.*B((EFn + p + chi)/kT) + Nd - Na;
lo = -10*ones(N,1); hi = 10*ones(N,1);
for b = 1:60
    mid = (lo + hi)/2;
    pos = rhof(mid) > 0;              % still net positive: raise psi
    lo(pos) = mid(pos); hi(~pos) = mid(~pos);
end
psi = (lo + hi)/2;

% ---------------- Newton iteration on Poisson's equation ----------------
h  = dx*1e-7;                          % cm
ef = 2./(1./eps(1:end-1) + 1./eps(2:end));   % permittivity at cell faces
for it = 1:200
    en = (EFn + psi + chi)/kT;
    ep = (-psi - chi - Eg - EFp)/kT;
    n  = Nc.*B(en).*(1 - base);   p = Nv.*B(ep).*(1 - side);
    dn = n/kT;   dp = -p/kT;          % derivatives of n and p with respect to psi
    rho = p - n + Nd - Na;

    R = zeros(N,1);
    R(2:N-1) = (ef(2:end).*(psi(3:N) - psi(2:N-1)) - ef(1:end-1).*(psi(2:N-1) - psi(1:N-2)))/h^2 ...
               + q*rho(2:N-1);
    main = zeros(N,1); lo = zeros(N-1,1); up = zeros(N-1,1);
    main(2:N-1) = -(ef(2:end) + ef(1:end-1))/h^2 + q*(dp(2:N-1) - dn(2:N-1));
    up(2:N-1)   = ef(2:end)/h^2;
    lo(1:N-2)   = ef(1:end-1)/h^2;
    main(1) = 1; main(N) = 1;          % Dirichlet ends (neutral contacts)
    J = spdiags([[lo;0] main [0;up]], -1:1, N, N);
    d = -J\R;
    d = sign(d).*kT.*log(1 + abs(d)/kT);   % log damping for robustness
    psi = psi + d;
    if max(abs(d)) < 1e-9, break; end
end

Ec = -psi - chi;
S.x   = x - x0;
S.Ec  = Ec;  S.Ev = Ec - Eg;
S.EFn = EFn; S.EFp = EFp; S.u = u;
S.F   = -[diff(psi)/h; NaN];           % field E = -dpsi/dx (V/cm), forward cell
S.iter = it;
S.design = upper(design); S.VBE = VBE; S.VCB = VCB;
end
