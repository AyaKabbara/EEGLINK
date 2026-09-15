function eeglink_load_eeg_v25()
%EEGLINK_LOAD_EEG_V25 Create a subject first, then import EEG into it.
global tree;
try
    before = [];
    try, before = tree.getSelectedNode; catch, end
    Form_New();
    drawnow;
    node = [];
    try, node = tree.getSelectedNode; catch, end
    if isempty(node) || ~isa(node,'EEGLinkTreeNode'), return; end
    nm = char(node.getName);
    if ~startsWith(nm,'S_'), return; end
    if ~isempty(before) && isequal(node,before), return; end
    Form_loadfiles(node);
catch ME
    errordlg(sprintf('Could not start EEG import:\n%s',ME.message),'EEGLINK');
end
end
