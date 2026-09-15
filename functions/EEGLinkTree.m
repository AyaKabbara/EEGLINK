classdef EEGLinkTree < handle
    properties
        UI
        Root = []
        Model = []
        JShim
        LastClickedNode = []
    end
    methods
        function obj=EEGLinkTree(parent)
            obj.UI=uitree(parent);
            obj.JShim=EEGLinkJTreeShim(obj);
            obj.UI.ClickedFcn=@(src,ev)obj.onClicked(ev);
            obj.UI.DoubleClickedFcn=@(src,ev)obj.onClicked(ev);
        end
        function setModel(obj,model)
            obj.Model=model;
            model.bindTree(obj);
        end
        function setSelectedNode(obj,node)
            if isempty(node) || isempty(node.UI) || ~isvalid(node.UI), return; end
            % Ensure the selected node is visible.  Legacy Java JTree
            % selection used to reveal nodes; modern uitree requires
            % explicit expansion of ancestor nodes.
            try
                p = node.ParentWrap;
                ancestors = {};
                while ~isempty(p)
                    ancestors{end+1} = p; %#ok<AGROW>
                    p = p.ParentWrap;
                end
                for ii = numel(ancestors):-1:1
                    if ~isempty(ancestors{ii}.UI) && isvalid(ancestors{ii}.UI)
                        expand(ancestors{ii}.UI);
                    end
                end
            catch
                try, expand(obj.UI); catch, end
            end
            obj.UI.SelectedNodes=node.UI;
            obj.LastClickedNode=node;
            try, scroll(obj.UI,node.UI); catch, end
        end
        function node=getSelectedNode(obj)
            % Compatibility helper used by the Pass 25 workflow launchers.
            node=[];
            try
                sel=obj.UI.SelectedNodes;
                if ~isempty(sel)
                    node=sel(1).NodeData;
                end
            catch
            end
            if isempty(node)
                node=obj.LastClickedNode;
            end
        end
        function j=getTree(obj), j=obj.JShim; end
        function set(obj,varargin)
            for k=1:2:numel(varargin)
                name=varargin{k}; val=varargin{k+1};
                try
                    set(obj.UI,name,val);
                catch
                    try, obj.UI.(name)=val; catch, end
                end
            end
        end
        function onClicked(obj,ev)
            try
                uiNode=ev.InteractionInformation.Node;
                if isempty(uiNode), return; end
                node=uiNode.NodeData;
                if ~isa(node,'EEGLinkTreeNode'), return; end
                obj.LastClickedNode=node;
                try, obj.UI.SelectedNodes=uiNode; catch, end
                obj.JShim.fireClicked(node);
            catch ME
                warning('EEGLINK:TreeClick','Tree click handling failed: %s',ME.message);
            end
        end
    end
end
