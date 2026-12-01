function savefigs(outdir, prefix)
% SAVEFIGS  Save every open figure as <prefix>_NN.png into outdir.
if nargin < 2, prefix = 'fig'; end
figs = findobj(0,'Type','figure');
[~, order] = sort([figs.Number]); figs = figs(order);
for k = 1:numel(figs)
    saveas(figs(k), fullfile(outdir, sprintf('%s_%02d.png', prefix, figs(k).Number)));
end
fprintf('Saved %d figures to %s\n', numel(figs), outdir);
end
