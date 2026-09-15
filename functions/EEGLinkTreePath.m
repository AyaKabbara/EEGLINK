classdef EEGLinkTreePath < handle
    properties
        Node
    end
    methods
        function obj=EEGLinkTreePath(node), obj.Node=node; end
        function n=getLastPathComponent(obj), n=obj.Node; end
    end
end
