tra=linear_tra1;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

Ontime_all=zeros(numtra,1);

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    [linear_tra1_s,disord_tra1_s]=separate_lineartra(selected_tra,3,7);
    
    x=dwelltime(disord_tra1_s);
    y=dwelltime(linear_tra1_s);
    x=x./10;
    y=y./10;


    Ontime_all(i)=mean(y);
    
end


tra=linear_tra2;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

Ontime_all1=zeros(numtra,1);

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    
    y=dwelltime(selected_tra);
    y=y./10;
    Ontime_all1(i)=mean(y);
    
end

Ontime_all2=[Ontime_all;Ontime_all1];
mean(Ontime_all2)
