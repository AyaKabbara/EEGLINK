function eeglink_source_progress(action,fraction,message)
%EEGLINK_SOURCE_PROGRESS Persistent progress display inside the source form.
% This avoids waitbar windows hiding behind the modal GUIDE dialog.
if nargin<1, action='update'; end
if nargin<2 || isempty(fraction), fraction=0; end
if nargin<3, message=''; end
fig=[];
try
    figs=findall(groot,'Type','figure');
    for k=1:numel(figs)
        nm=string(get(figs(k),'Name'));
        if contains(lower(nm),'compute sources') || contains(lower(nm),'source reconstruction')
            fig=figs(k); break;
        end
    end
catch
end
if isempty(fig) || ~isgraphics(fig), return; end

switch lower(action)
    case 'clear'
        try, delete(findall(fig,'Tag','EEGLINK_SourceProgress')); catch, end
        return
    case {'start','update','done'}
        % continue below
    otherwise
        return
end

fraction=max(0,min(1,double(fraction)));
container=findall(fig,'Tag','EEGLINK_SourceProgress');
if isempty(container)
    oldUnits=get(fig,'Units'); set(fig,'Units','pixels'); fp=get(fig,'Position'); set(fig,'Units',oldUnits);
    w=max(500,fp(3)-70);
    container=uipanel('Parent',fig,'Tag','EEGLINK_SourceProgress','Units','pixels', ...
        'Position',[35 18 w 78],'BackgroundColor',[1 1 1], ...
        'BorderType','line','HighlightColor',[.75 .78 .82]);
    uicontrol('Parent',container,'Style','text','Tag','EEGLINK_SourceProgressText', ...
        'Units','pixels','Position',[12 42 w-28 24],'HorizontalAlignment','left', ...
        'FontUnits','points','FontSize',10,'FontWeight','bold', ...
        'BackgroundColor',[1 1 1],'String','Preparing source reconstruction...');
    track=uipanel('Parent',container,'Tag','EEGLINK_SourceProgressTrack','Units','pixels', ...
        'Position',[12 14 w-28 18],'BorderType','line','BackgroundColor',[.91 .92 .94]);
    uipanel('Parent',track,'Tag','EEGLINK_SourceProgressFill','Units','normalized', ...
        'Position',[0 0 0.001 1],'BorderType','none','BackgroundColor',[.18 .42 .67]);
end
try
    txt=findall(container,'Tag','EEGLINK_SourceProgressText');
    if ~isempty(txt), set(txt(1),'String',char(message)); end
    fill=findall(container,'Tag','EEGLINK_SourceProgressFill');
    if ~isempty(fill), set(fill(1),'Position',[0 0 max(0.001,fraction) 1]); end
    uistack(container,'top');
    set(fig,'Visible','on');
    drawnow;
catch
end
if strcmpi(action,'done')
    pause(0.15);
end
end
