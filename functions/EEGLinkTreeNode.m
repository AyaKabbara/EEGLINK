classdef EEGLinkTreeNode < handle
    properties
        UI = []
        Name char = ''
        ParentWrap = []
        ChildrenWrap = {}
        PendingIcon = []
    end
    methods
        function obj = EEGLinkTreeNode(varargin)
            % Compatibility wrapper for removed uitreenode('v0',...).
            % Expected legacy args: type, name, icon, allowsChildren
            if nargin >= 2
                obj.Name = char(varargin{2});
            elseif nargin >= 1
                obj.Name = char(varargin{1});
            end
            if nargin >= 3
                obj.PendingIcon = varargin{3};
            end
        end
        function attachTo(obj,parent)
            if isa(parent,'EEGLinkTreeNode')
                pui = parent.UI;
                obj.ParentWrap = parent;
                if ~any(cellfun(@(x) isequal(x,obj), parent.ChildrenWrap))
                    parent.ChildrenWrap{end+1} = obj;
                end
            elseif isa(parent,'EEGLinkTree')
                pui = parent.UI;
                obj.ParentWrap = [];
            else
                error('EEGLINK:TreeParent','Unsupported tree parent.');
            end
            if isempty(obj.UI) || ~isvalid(obj.UI)
                obj.UI = uitreenode(pui,'Text',obj.Name);
                obj.UI.NodeData = obj;
                obj.applyPendingIcon();
            else
                obj.UI.Parent = pui;
            end
        end
        function setIcon(obj,icon)
            obj.PendingIcon = icon;
            obj.applyPendingIcon();
        end
        function applyPendingIcon(obj)
            if isempty(obj.UI) || ~isvalid(obj.UI) || isempty(obj.PendingIcon), return; end
            try
                % Modern TreeNode.Icon accepts file paths or numeric image arrays.
                if isnumeric(obj.PendingIcon) || ischar(obj.PendingIcon) || isstring(obj.PendingIcon)
                    obj.UI.Icon = obj.PendingIcon;
                end
            catch
                % Old code often passes java.awt.Image; silently skip that legacy icon.
            end
        end
        function n = getName(obj), n = obj.Name; end
        function p = getParent(obj), p = obj.ParentWrap; end
        function n = getChildCount(obj), n = numel(obj.ChildrenWrap); end
        function c = getFirstChild(obj)
            if isempty(obj.ChildrenWrap), c = []; else, c = obj.ChildrenWrap{1}; end
        end
        function c = getChildAt(obj,idx)
            % Legacy DefaultMutableTreeNode compatibility.
            % Java indexing is zero-based; MATLAB cell indexing is one-based.
            idx = double(idx);
            if idx < 0 || idx >= numel(obj.ChildrenWrap)
                error('EEGLINK:TreeChildIndex','Child index out of range.');
            end
            c = obj.ChildrenWrap{idx+1};
        end
        function n = getNextNode(obj)
            % Depth-first traversal compatible with DefaultMutableTreeNode.getNextNode().
            if ~isempty(obj.ChildrenWrap)
                n = obj.ChildrenWrap{1}; return;
            end
            cur = obj;
            while ~isempty(cur.ParentWrap)
                p = cur.ParentWrap;
                idx = find(cellfun(@(x) isequal(x,cur), p.ChildrenWrap),1);
                if ~isempty(idx) && idx < numel(p.ChildrenWrap)
                    n = p.ChildrenWrap{idx+1}; return;
                end
                cur = p;
            end
            n = [];
        end
    end
end
