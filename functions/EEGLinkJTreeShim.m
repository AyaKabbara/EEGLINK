classdef EEGLinkJTreeShim < handle
    properties
        TreeWrap
        MousePressedCallback = []
        MouseClickedCallback = []
    end
    methods
        function obj=EEGLinkJTreeShim(treeWrap), obj.TreeWrap=treeWrap; end
        function p=getPathForLocation(obj,~,~)
            n=obj.TreeWrap.LastClickedNode;
            if isempty(n), p=[]; else, p=EEGLinkTreePath(n); end
        end
        function set(obj,varargin)
            for k=1:2:numel(varargin)
                name=varargin{k}; val=varargin{k+1};
                if isprop(obj,name), obj.(name)=val; end
            end
        end
        function fireClicked(obj,node)
            obj.TreeWrap.LastClickedNode=node;
            cb=obj.MouseClickedCallback;
            if isempty(cb), return; end
            ev=EEGLinkTreeEvent(obj,false);
            EEGLinkJTreeShim.invoke(cb,obj,ev);
        end
        function firePressed(obj,node,meta)
            obj.TreeWrap.LastClickedNode=node;
            cb=obj.MousePressedCallback;
            if isempty(cb), return; end
            ev=EEGLinkTreeEvent(obj,meta);
            EEGLinkJTreeShim.invoke(cb,obj,ev);
        end
    end
    methods(Static)
        function invoke(cb,src,ev)
            try
                if iscell(cb)
                    feval(cb{1},src,ev,cb{2:end});
                else
                    feval(cb,src,ev);
                end
            catch ME
                warning('EEGLINK:TreeCallback','Tree callback failed: %s',ME.message);
            end
        end
    end
end
