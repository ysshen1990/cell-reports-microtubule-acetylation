function [Segv]=cal_Segv(tracing)
k=tracing(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

Segv=zeros(numtra,1);
 
for i=1:length(lk)
    selected_tra=tracing(dk(i):dk(i)+lk(i)-1,:);
    [x1,y1,r1]=trapdf_simplified(selected_tra,1,100000);
%      r1=r1*0.133;
   r1=r1*0.107;
%   r1=r1*1.123;
    T=dwelltime(selected_tra);
    T1=T*0.1;
%     T1=T*1;
%     T1=T*0.2;
    Segv(i)=sum(r1)/T1;
   
end
