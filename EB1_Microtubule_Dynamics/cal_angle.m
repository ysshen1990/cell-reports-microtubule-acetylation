function Angle=cal_angle(tra,tau)

k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

Angle=zeros(length(tra),1);
N=1;

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    [state ratio]=active_ratio_r(selected_tra,tau); 
    n=size(state,1);
    Angle(N:N+n-1)=state(:,1);
    N=N+n;
end
Angle(N:end)=[];
end

