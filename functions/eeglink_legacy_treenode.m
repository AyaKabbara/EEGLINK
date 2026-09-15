function node = eeglink_legacy_treenode(varargin)
% Compatibility replacement for removed uitreenode('v0',...).
node = EEGLinkTreeNode(varargin{:});
end
