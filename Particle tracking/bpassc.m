function res = bpassc(image,lnoise,lobject,thbp)

if nargin<4
   thbp=0;
end
if nargin<3
   r=0;
else
image=double(image);
r=ceil(lobject);
x2=(-r:r).^2;
x22=ones(r*2+1,1)*x2;
d=sqrt(x22+x22');
box=d<=lobject;
box=box/sum(sum(box));
end

rga=ceil(5*lnoise);
if lnoise==0
   gaussian=1;
else
   gaussian=exp(-((-rga:rga)/(2*lnoise)).^2);
   gaussian=gaussian/sum(gaussian);
end
gconv = conv2(image',gaussian','same');
gconv = conv2(gconv',gaussian','same');
if r
res=gconv-conv2(image,box,'same');
else res=gconv;
end

lzero = max(r,rga);
res(1:lzero,:) = 0;
res((end - lzero + 1):end,:) = 0;
res(:,1:lzero) = 0;
res(:,(end - lzero + 1):end) = 0;
res(res<thbp)=0;
