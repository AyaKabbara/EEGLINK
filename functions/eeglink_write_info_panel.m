function eeglink_write_info_panel(info_panel,labels,values)
%EEGLINK_WRITE_INFO_PANEL Replace the Information panel contents atomically.
% Clears both MATLAB controls and legacy Java containers so information from
% a previous tree selection cannot remain underneath the current selection.
if isempty(info_panel) || ~isgraphics(info_panel), return; end
if isstring(labels), labels=cellstr(labels); end
if isstring(values), values=cellstr(values); end
if numel(labels)~=numel(values), error('EEGLINK:InfoPanel','labels and values must have the same length.'); end

T=eeglink_theme();
panelBg=T.Card;
textCol=T.Text;
try
    delete(allchild(info_panel));
catch
    try
        kids=get(info_panel,'Children');
        delete(kids);
    catch
    end
end
set(info_panel,'Visible','on','BackgroundColor',panelBg,'BorderType','none');

n=numel(labels);
if n==0, return; end
top=0.90;
rowH=min(0.125,0.72/max(n,1));
gap=min(0.025,rowH*0.18);
for i=1:n
    y=top-i*rowH;
    if y<0.02, y=0.02; end
    uicontrol('Parent',info_panel,'Style','text','Units','normalized', ...
        'Position',[0.04 y 0.44 max(0.070,rowH-gap)], ...
        'String',[char(string(labels{i})) ':'], ...
        'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',10, ...
        'FontWeight','bold','ForegroundColor',textCol,'BackgroundColor',panelBg, ...
        'Tag','EEGLINK_InfoText');
    uicontrol('Parent',info_panel,'Style','text','Units','normalized', ...
        'Position',[0.49 y 0.47 max(0.070,rowH-gap)], ...
        'String',char(string(values{i})), ...
        'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',10, ...
        'FontWeight','normal','TooltipString',char(string(values{i})),'ForegroundColor',textCol,'BackgroundColor',panelBg, ...
        'Tag','EEGLINK_InfoText');
end
end
