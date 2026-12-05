% GRADE_COMPOSITION  Table B1 of the report: composition of the parabolic
% InGaAsP grade of Design F, In(1-x)Ga(x)As(y)P(1-y) lattice matched to InP.
% Lattice match and bandgap from Nahory et al. [5]:
%   x = 0.1894*y/(0.4184 - 0.013*y),   Eg(y) = 1.35 - 0.72*y + 0.12*y^2 (eV)
clear;
P = hbt_params();
z = (0:15:P.wg)';                      % position in the grade (nm)
u = 1 - (1 - z/P.wg).^2;               % parabolic grade, the same as in hbt_bands.m
Eg = 0.75 + 0.60*u;                    % end points of (B2), so the grade ends at InP
c = 1.35 - Eg;                         % solve 0.12*y^2 - 0.72*y + c = 0
y = (0.72 - sqrt(max(0.72^2 - 4*0.12*c, 0)))/(2*0.12);   % root between 0 and 1
y = min(max(y, 0), 1);
x = 0.1894*y./(0.4184 - 0.013*y);      % gallium fraction
fprintf('%8s %6s %8s %6s %6s   %s\n', 'z (nm)', 'u', 'Eg (eV)', 'y', 'x', 'composition');
for k = 1:numel(z)
    fprintf('%8.0f %6.2f %8.3f %6.2f %6.2f   In%.2fGa%.2fAs%.2fP%.2f\n', ...
            z(k), u(k), Eg(k), y(k), x(k), 1 - x(k), x(k), y(k), 1 - y(k));
end
