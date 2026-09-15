function C=eeglink_nav_icon(kind,T)
%EEGLINK_NAV_ICON Small flat monochrome icons for the Pass 25 navigation rail.
if nargin<2, T=eeglink_theme(); end
n=28; C=zeros(n,n,3);
for ch=1:3, C(:,:,ch)=T.Navy(ch); end
fg=[0.93 0.96 1.00];
mask=false(n,n);
kind=lower(char(kind));
switch kind
    case 'new'
        mask(7:22,7:22)=true; mask(9:20,9:20)=false;
        mask(13:16,10:19)=true; mask(10:19,13:16)=true;
    case 'load'
        mask(20:22,6:22)=true; mask(8:18,13:15)=true;
        for k=0:5, mask(14+k,8+k:20-k)=true; end
    case 'multi'
        mask=mask|disc(9,10,4,n)|disc(19,10,4,n)|disc(14,19,5,n);
        mask(8:11,8:10)=false; mask(8:11,18:20)=false; mask(17:21,12:16)=false;
    case 'bids'
        mask(6:10,6:10)=true; mask(6:10,18:22)=true; mask(18:22,6:10)=true; mask(18:22,18:22)=true;
        mask(12:16,12:16)=true;
    case 'group'
        mask(19:22,5:9)=true; mask(14:22,12:16)=true; mask(8:22,19:23)=true;
        mask(22:23,4:24)=true;
    case 'dyn'
        x=4:24; y=round(14+5*sin((x-4)/20*2*pi)); mask=drawpts(mask,x,y,2);
    case 'gdyn'
        x=4:24; y1=round(10+4*sin((x-4)/20*2*pi)); y2=round(18+4*sin((x-4)/20*2*pi+0.8));
        mask=drawpts(mask,x,y1,1); mask=drawpts(mask,x,y2,1);
    case 'save'
        mask(5:23,6:22)=true; mask(7:21,8:20)=false;
        mask(7:11,10:18)=true; mask(16:21,10:18)=true; mask(18:19,12:16)=false;
    otherwise
        mask(8:20,8:20)=true; mask(10:18,10:18)=false;
end
for ch=1:3
    layer=C(:,:,ch); layer(mask)=fg(ch); C(:,:,ch)=layer;
end
end

function m=disc(cx,cy,r,n)
[X,Y]=meshgrid(1:n,1:n); m=(X-cx).^2+(Y-cy).^2<=r^2;
end
function m=drawpts(m,x,y,r)
[nr,nc]=size(m);
for i=1:numel(x)
    rr=max(1,y(i)-r):min(nr,y(i)+r); cc=max(1,x(i)-r):min(nc,x(i)+r); m(rr,cc)=true;
end
end
