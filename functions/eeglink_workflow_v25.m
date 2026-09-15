function eeglink_workflow_v25(mode)
%EEGLINK_WORKFLOW_V25 Consistent single-subject / batch launcher.
global tree rootNode allsubjects;
T=eeglink_theme();
mode=lower(string(mode));
labels=struct('preprocessing','Preprocessing','source','Source Reconstruction','connectivity','Connectivity');
titleText=labels.(char(mode));

f=figure('Name',['EEGLINK - ' titleText],'NumberTitle','off','MenuBar','none','ToolBar','none', ...
    'Color',T.Bg,'Units','pixels','Position',[400 220 620 410],'Resize','off','WindowStyle','normal');
movegui(f,'center');
card=uipanel(f,'Units','normalized','Position',[.05 .08 .90 .84],'BackgroundColor',T.Card, ...
    'BorderType','line','HighlightColor',T.Border);
uicontrol(card,'Style','text','Units','normalized','Position',[.06 .80 .88 .11], ...
    'String',titleText,'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points', ...
    'FontSize',T.FontTitle,'FontWeight','bold','ForegroundColor',T.Navy,'BackgroundColor',T.Card);
uicontrol(card,'Style','text','Units','normalized','Position',[.06 .69 .88 .10], ...
    'String','Choose what data you want to process. Nothing is assumed automatically.', ...
    'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',T.FontBody, ...
    'ForegroundColor',T.Muted,'BackgroundColor',T.Card);

uicontrol(card,'Style','pushbutton','Units','normalized','Position',[.07 .48 .40 .16], ...
    'String','Selected subject / signal','FontName',T.FontName,'FontUnits','points','FontSize',10, ...
    'FontWeight','bold','BackgroundColor',[.94 .97 1],'ForegroundColor',T.Navy,'Callback',@runSelected);
uicontrol(card,'Style','pushbutton','Units','normalized','Position',[.53 .48 .40 .16], ...
    'String','Batch / multiple subjects','FontName',T.FontName,'FontUnits','points','FontSize',10, ...
    'FontWeight','bold','BackgroundColor',[.94 .97 1],'ForegroundColor',T.Navy,'Callback',@runBatch);

uicontrol(card,'Style','text','Units','normalized','Position',[.07 .31 .40 .13], ...
    'String','Uses the item currently selected in the Database tree. For a subject, you can choose among its available EEG/epochs.', ...
    'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',9, ...
    'ForegroundColor',T.Muted,'BackgroundColor',T.Card);
uicontrol(card,'Style','text','Units','normalized','Position',[.53 .31 .40 .13], ...
    'String','Opens the existing multi-subject selector so the same operation can run across several subjects/epochs.', ...
    'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',9, ...
    'ForegroundColor',T.Muted,'BackgroundColor',T.Card);
uicontrol(card,'Style','pushbutton','Units','normalized','Position',[.72 .08 .21 .10], ...
    'String','Cancel','FontName',T.FontName,'FontUnits','points','FontSize',9.5,'Callback',@(s,e)delete(f));

    function runSelected(~,~)
        node=[]; try, node=tree.getSelectedNode; catch, end
        if isempty(node)
            errordlg('Select a subject, EEG, epoch, or reconstructed signal in the Database tree first.','EEGLINK'); return;
        end
        try, nm=char(node.getName); catch, nm=''; end
        if isempty(nm) || any(strcmp(nm,{'Subjects','Database'}))
            errordlg('Select a subject, EEG, epoch, or reconstructed signal in the Database tree first.','EEGLINK'); return;
        end
        delete(f); drawnow;
        try
            if startsWith(nm,'S_')
                subjName=extractAfter(string(nm),2);
                idx=find(strcmp(allsubjects.names,char(subjName)),1);
                switch mode
                    case "preprocessing"
                        [ok,msg]=eeglink_prepare_eeglab(true); if ~ok, error(msg); end
                        Form_preprocessSegments(idx,node);
                    case "source"
                        [ok,msg]=eeglink_prepare_fieldtrip(true); if ~ok, error(msg); end
                        Form_recSrcSegments(idx,node);
                    case "connectivity"
                        Form_connectivityAll(idx,node);
                end
            else
                switch mode
                    case "preprocessing"
                        [ok,msg]=eeglink_prepare_eeglab(true); if ~ok, error(msg); end
                        eeglink_preprocess_form(node,tree);
                    case "source"
                        [ok,msg]=eeglink_prepare_fieldtrip(true); if ~ok, error(msg); end
                        eeglink_reconstruct_selected(node);
                    case "connectivity"
                        eeglink_connectivity_selected(node);
                end
            end
        catch ME
            errordlg(sprintf('%s could not start:\n%s',titleText,ME.message),'EEGLINK');
        end
    end

    function runBatch(~,~)
        delete(f); drawnow;
        try
            if isempty(rootNode)
                try, rootNode=tree.Root; catch, end
            end
            switch mode
                case "preprocessing"
                    [ok,msg]=eeglink_prepare_eeglab(true); if ~ok, error(msg); end
                    preprocess_many_subjects(rootNode);
                case "source"
                    [ok,msg]=eeglink_prepare_fieldtrip(true); if ~ok, error(msg); end
                    Form_reconstruct_many_subjects(rootNode);
                case "connectivity", Form_conn_many_subjects(rootNode);
            end
        catch ME
            errordlg(sprintf('Batch %s could not start:\n%s',titleText,ME.message),'EEGLINK');
        end
    end
end
