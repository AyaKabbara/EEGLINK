function eeglink_reconstruct_selected(node)
%EEGLINK_RECONSTRUCT_SELECTED Resolve selected EEG/epoch and open source form.
[EEG,subjIndex,~,~,~]=eeglink_resolve_eeg_node(node);
Form_inverseMethod(EEG,node,subjIndex);
end
