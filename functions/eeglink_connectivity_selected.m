function eeglink_connectivity_selected(node)
%EEGLINK_CONNECTIVITY_SELECTED Resolve a selected reconstructed signal.
global alleegs alleegs_src allepochs_src alleegs_preprocessed_src allepochs_preprocessed_src allsubjects;
if isempty(node), error('Select a reconstructed signal in the Database tree first.'); end
nm=char(node.getName); data=[];
subjectNode=find_subject_node(node);
subjIndex=subject_index(subjectNode,allsubjects);

if strcmp(nm,'Reconstructed EEG')
    data=alleegs_src{subjIndex};
elseif startsWith(nm,'Reconstructed Epoch') && ~startsWith(nm,'Reconstructed Preprocessed')
    tok=regexp(nm,'Reconstructed Epoch[_ ](\d+)','tokens','once');
    if isempty(tok), error('Could not determine epoch number.'); end
    data=allepochs_src{subjIndex,str2double(tok{1})};
elseif strcmp(nm,'Reconstructed Preprocessed EEG')
    data=alleegs_preprocessed_src{subjIndex};
elseif startsWith(nm,'Reconstructed Preprocessed Epoch')
    tok=regexp(nm,'Reconstructed Preprocessed Epoch[_ ](\d+)','tokens','once');
    if isempty(tok), error('Could not determine epoch number.'); end
    data=allepochs_preprocessed_src{subjIndex,str2double(tok{1})};
else
    error('Connectivity requires a reconstructed EEG/epoch node.');
end
if isempty(data), error('The selected reconstructed dataset is empty.'); end
base=alleegs{subjIndex};
if isempty(base) || ~isfield(base,'srate'), error('Sampling rate could not be resolved for this subject.'); end
Form_connectivity({data},base.srate,node,0);
end

function s=find_subject_node(node)
s=node;
while ~isempty(s)
    try, nm=char(s.getName); catch, nm=''; end
    if startsWith(nm,'S_'), return; end
    try, s=s.getParent; catch, s=[]; end
end
error('Could not resolve the subject from the selected tree node.');
end

function idx=subject_index(node,allsubjects)
nm=char(node.getName); if startsWith(nm,'S_'), nm=nm(3:end); end
idx=find(strcmp(allsubjects.names,nm),1); if isempty(idx), error('Could not resolve subject %s.',nm); end
end
