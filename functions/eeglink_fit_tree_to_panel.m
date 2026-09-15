function eeglink_fit_tree_to_panel(tree,panel)
%EEGLINK_FIT_TREE_TO_PANEL Fill the Database panel in R2026a.
% Uses the panel's actual pixel extent rather than legacy GUIDE character
% units, which avoids the narrow tree seen on HiDPI screens.
if isempty(tree) || ~isa(tree,'EEGLinkTree') || isempty(tree.UI) || ~isvalid(tree.UI), return; end
if isempty(panel) || ~isgraphics(panel), return; end
try
    tree.UI.Parent = panel;

    % Width/height in actual pixels. getpixelposition is stable regardless of
    % the panel's original GUIDE Units setting.
    pp = getpixelposition(panel,false);
    panelW = max(120,pp(3));
    panelH = max(140,pp(4));

    margin = 12;
    header = 58;
    w = max(120,panelW - 2*margin);
    h = max(100,panelH - header - margin);

    tree.UI.Position = [margin margin w h];
    tree.UI.Visible = 'on';
    try, tree.UI.Enable = 'on'; catch, end
    try
        tree.UI.FontName = get(groot,'defaultUicontrolFontName');
        tree.UI.FontSize = 12;
    catch
    end
    try, uistack(tree.UI,'top'); catch, end
    drawnow limitrate;
catch ME
    warning('EEGLINK:TreeLayout','Could not lay out Subjects tree: %s',ME.message);
end
end
