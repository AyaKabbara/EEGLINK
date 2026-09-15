function [tree,container] = eeglink_legacy_uitree(varargin)
% Compatibility replacement for removed uitree('v0',...).
parent=[];
for k=1:2:numel(varargin)-1
    if ischar(varargin{k}) || isstring(varargin{k})
        if strcmpi(varargin{k},'Parent'), parent=varargin{k+1}; end
    end
end
if isempty(parent), parent=gcf; end
tree=EEGLinkTree(parent);
container=tree.UI;
end
