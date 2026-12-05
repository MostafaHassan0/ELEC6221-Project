% FIG_STRUCTURES  Fig. G1 of the report: layer structures of Designs A, E and F.
% Thicknesses and doping are those of Table I (after Chau et al. [1]); the layer
% heights are drawn to a fixed visual scale, not to the real thickness.
clear; close all;
cInP = [0.68 0.82 0.96];              % InP
cGA  = [0.98 0.78 0.56];              % In0.53Ga0.47As
% each layer: label, detail, drawn height, material (0 = InGaAs, 1 = InP, 2 = grade)
top = {
  'n^+ InP emitter contact', '150 nm, 1.6 \times 10^{19} cm^{-3}', 1.4, 1
  'n InP emitter',           '70 nm, 5 \times 10^{17} cm^{-3}',    1.2, 1
  'i InGaAs spacer, 10 nm',  '',                                   0.65, 0
  'p^+ InGaAs base',         '50 nm, 1 \times 10^{19} cm^{-3}',    1.1, 0 };
sub = {'n^+ InGaAs subcollector', '500 nm, 2 \times 10^{19} cm^{-3}', 1.4, 0};
coll.A = {'n^- InGaAs collector', '300 nm, 5 \times 10^{16} cm^{-3}', 3.3, 0};
coll.E = {'n^- InP collector',    '300 nm, 5 \times 10^{16} cm^{-3}', 3.3, 1};
coll.F = {'n^- InGaAsP grade (parabolic)', '150 nm, 5 \times 10^{16} cm^{-3}', 1.65, 2
          'n^- InP collector',             '150 nm, 5 \times 10^{16} cm^{-3}', 1.65, 1};
designs = {'A', 'E', 'F'};
titles  = {'(a) Design A: SHBT', '(b) Design E: abrupt DHBT', '(c) Design F: graded DHBT'};

figure('Units', 'centimeters', 'Position', [2 2 18 9], 'Color', 'w');
axes('Position', [0.01 0.10 0.98 0.84]); hold on; axis off;
w = 5.6; gap = 0.7;                   % column width and spacing (drawing units)
for k = 1:3
    L = [top; coll.(designs{k}); sub];
    x0 = (k - 1)*(w + gap);
    y = sum(cell2mat(L(:,3)));
    text(x0 + w/2, y + 0.45, titles{k}, 'HorizontalAlignment', 'center', ...
         'FontWeight', 'bold', 'FontSize', 10);
    for i = 1:size(L, 1)
        h = L{i,3}; y = y - h;
        switch L{i,4}
            case 0, patch(x0 + [0 w w 0], y + [0 0 h h], cGA, 'EdgeColor', 'k');
            case 1, patch(x0 + [0 w w 0], y + [0 0 h h], cInP, 'EdgeColor', 'k');
            case 2  % colour graded from InGaAs (top) to InP (bottom), drawn as thin strips
                ns = 60;
                for j = 1:ns
                    t = (j - 0.5)/ns;                 % 0 at the bottom, 1 at the top
                    c = t*cGA + (1 - t)*cInP;
                    patch(x0 + [0 w w 0], y + h*[(j-1) (j-1) j j]/ns, c, 'EdgeColor', 'none');
                end
                patch(x0 + [0 w w 0], y + [0 0 h h], 'w', 'FaceColor', 'none', 'EdgeColor', 'k');
        end
        if isempty(L{i,2})
            text(x0 + w/2, y + h/2, L{i,1}, 'HorizontalAlignment', 'center', 'FontSize', 8.5);
        else
            text(x0 + w/2, y + h/2 + 0.2, L{i,1}, 'HorizontalAlignment', 'center', 'FontSize', 8.5);
            text(x0 + w/2, y + h/2 - 0.27, L{i,2}, 'HorizontalAlignment', 'center', 'FontSize', 7);
        end
    end
end
% legend boxes
yl = -0.75;
patch([0 0.5 0.5 0], yl + [0 0 0.3 0.3], cInP, 'EdgeColor', 'k');
text(0.65, yl + 0.15, 'InP', 'FontSize', 8);
patch(3.3 + [0 0.5 0.5 0], yl + [0 0 0.3 0.3], cGA, 'EdgeColor', 'k');
text(3.95, yl + 0.15, 'In_{0.53}Ga_{0.47}As', 'FontSize', 8);
for j = 1:20
    c = ((j - 0.5)/20)*cInP + (1 - (j - 0.5)/20)*cGA;   % InGaAs on the left, InP on the right
    patch(6.9 + 0.5*[(j-1) j j (j-1)]/20, yl + [0 0 0.3 0.3], c, 'EdgeColor', 'none');
end
patch(6.9 + [0 0.5 0.5 0], yl + [0 0 0.3 0.3], 'w', 'FaceColor', 'none', 'EdgeColor', 'k');
text(7.55, yl + 0.15, 'InGaAsP grade', 'FontSize', 8);
text(3*w + 2*gap, yl + 0.15, 'Layer heights not to scale', 'FontSize', 8, ...
     'FontAngle', 'italic', 'HorizontalAlignment', 'right');
xlim([-0.1 3*w + 2*gap + 0.1]); ylim([-0.9 9.7]);
set(gcf, 'PaperUnits', 'centimeters', 'PaperSize', [18 9], 'PaperPosition', [0 0 18 9]);
print('-dpdf', '-r300', '../figures/fig_structures.pdf');
print('-dpng', '-r300', '../figures/fig_structures.png');
