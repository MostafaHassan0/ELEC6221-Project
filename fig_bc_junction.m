% FIG_BC_JUNCTION  Fig. 1 and Table II of the report: conduction band at the
% base-collector junction of the three designs for several VCB, and the barrier
% an electron leaving the base has to cross.
clear; close all;
P = hbt_params();
VBE = 0.70;
VCB = [0 0.75 2];
designs = {'A', 'E', 'F'};
names   = {'A (SHBT)', 'E (abrupt DHBT)', 'F (graded DHBT)'};
col = [0 0 0; 0 0.45 0.74; 0.85 0.33 0.10];

fprintf('\n%-16s %6s %10s %10s %12s %10s\n', 'Design', 'VCB', 'phi_B (eV)', 'bump (eV)', 'Epk (kV/cm)', 'Wdep (nm)');
figure('Units', 'centimeters', 'Position', [2 2 8.8 12]);
for k = 1:3
    ax(k) = subplot(3, 1, k); hold on; box on;
    set(gca, 'Position', [0.18, 0.08 + (3 - k)*0.31, 0.77, 0.2]);   % room for the y label
    for j = 1:numel(VCB)
        S = hbt_bands(designs{k}, VBE, VCB(j), P);
        i0 = find(S.x >= 0, 1);
        Ecb = S.Ec(find(S.x >= -20, 1));          % Ec in the neutral base
        % barrier: highest Ec on the collector side above the base Ec
        phiB = max(0, max(S.Ec(i0:end)) - Ecb);
        Epk  = max(abs(S.F(i0:find(S.x >= P.Wc - 50, 1))));   % stay clear of the n-/n+ step
        % local bump: any rise of Ec after the electron has already dropped, looked for
        % across the junction and the grade only (x <= wg + 50 nm, clear of the n+ subcollector)
        ib = find(S.x >= -20, 1); Ecs = S.Ec(ib:find(S.x >= P.wg + 50, 1));
        bump = max(Ecs - cummin(Ecs));
        % depletion edge: where the field falls to 5 % of its peak (or the collector end)
        iw = find(abs(S.F(i0:end)) < 0.05*Epk, 1);
        Wd = min(S.x(i0 + iw - 1), P.Wc);
        fprintf('%-16s %6.2f %10.3f %10.3f %12.1f %10.0f\n', names{k}, VCB(j), phiB, bump, Epk/1e3, Wd);
        keep = S.x >= -20 & S.x <= 200;
        plot(S.x(keep), S.Ec(keep) - Ecb, '-', 'Color', col(j,:), 'LineWidth', 1.2, 'Tag', 'curve');
    end
    plot([0 0], [-3 0.5], ':', 'Color', [0.6 0.6 0.6], 'Tag', 'guide');
    if k == 3, plot([P.wg P.wg], [-3 0.5], ':', 'Color', [0.6 0.6 0.6], 'Tag', 'guide'); end
    xlim([-20 200]); ylim([-3 0.5]);
    ylabel('E_c - E_{c,base} (eV)');
    title(names{k}, 'FontWeight', 'normal', 'FontSize', 8);
    set(gca, 'FontSize', 8);
end
xlabel('Position from the base-collector junction (nm)');
% keep only the lines this script drew: anything else that reached these axes
% (for example from another open app or figure) is removed before printing
L = findobj(gcf, 'Type', 'line'); t = get(L, 'Tag'); if ~iscell(t), t = {t}; end
delete(L(~ismember(t, {'curve', 'guide'})));
hc = flipud(findobj(ax(1), 'Tag', 'curve'));   % the three curves in the order drawn
legend(hc, {'V_{CB} = 0 V', 'V_{CB} = 0.75 V', 'V_{CB} = 2 V'}, ...
    'Location', 'southwest', 'FontSize', 6);
set(gcf, 'PaperUnits', 'centimeters', 'PaperSize', [8.8 12], 'PaperPosition', [0 0 8.8 12]);
