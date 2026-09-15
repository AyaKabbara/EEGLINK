classdef EEGLinkTreeModel < handle
    properties
        Root
        Tree
    end
    methods
        function obj = EEGLinkTreeModel(root)
            obj.Root = root;
        end
        function bindTree(obj,tree)
            obj.Tree = tree;
            tree.Root = obj.Root;
            obj.Root.attachTo(tree);
        end
        function insertNodeInto(obj,child,parent,~)
            % Insert into both the compatibility model and the visible
            % modern MATLAB uitree.  Do not rely on legacy Java JTree
            % repaint/selection side effects.
            child.attachTo(parent);

            try
                drawnow;
            catch
            end

            % Explicitly expand the parent/root so a newly added subject is
            % immediately visible in R2026a.
            try
                if isa(parent,'EEGLinkTreeNode') && ~isempty(parent.UI) && isvalid(parent.UI)
                    expand(parent.UI);
                elseif ~isempty(obj.Tree) && ~isempty(obj.Tree.UI) && isvalid(obj.Tree.UI)
                    expand(obj.Tree.UI,'all');
                end
            catch
                try, expand(obj.Tree.UI,'all'); catch, end
            end

            % Force selection of the newly inserted UI node.  This also
            % serves as a sanity check that it belongs to the visible tree.
            try
                if ~isempty(obj.Tree) && ~isempty(child.UI) && isvalid(child.UI)
                    obj.Tree.UI.SelectedNodes = child.UI;
                    obj.Tree.LastClickedNode = child;
                    try, scroll(obj.Tree.UI,child.UI); catch, end
                    % Programmatic tree insertions do not emit ClickedFcn in
                    % modern uitree. Fire the compatibility callback so the
                    % Visualization/Information cards update immediately.
                    try, obj.Tree.JShim.fireClicked(child); catch, end
                end
            catch ME
                warning('EEGLINK:TreeInsertVisible', ...
                    'Node was added to the model but could not be selected in the visible tree: %s',ME.message);
            end
            drawnow;
        end
        function removeNodeFromParent(obj,node)
            p = node.ParentWrap;
            if ~isempty(p)
                idx = find(cellfun(@(x) isequal(x,node), p.ChildrenWrap),1);
                if ~isempty(idx), p.ChildrenWrap(idx) = []; end
            end
            if ~isempty(node.UI) && isvalid(node.UI)
                delete(node.UI);
            end
            node.UI = [];
            node.ParentWrap = [];
        end
    end
end
