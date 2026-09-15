classdef EEGLinkTreeEvent < handle
    properties
        Source
        MetaDown logical = false
    end
    methods
        function obj=EEGLinkTreeEvent(source,meta)
            obj.Source=source;
            if nargin>1, obj.MetaDown=logical(meta); end
        end
        function x=getX(~), x=0; end
        function y=getY(~), y=0; end
        function s=getSource(obj), s=obj.Source; end
        function tf=isMetaDown(obj), tf=obj.MetaDown; end
    end
end
