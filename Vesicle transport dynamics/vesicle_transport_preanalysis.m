
%projected_tra=long_tra_3_20(:,[1,2,5,6]);

tra=projected_tra;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

L_lin=zeros(numtra,1);
L_dis=zeros(numtra,1);

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    [linear_tra1_s,disord_tra1_s]=separate_lineartra(selected_tra,3,7);
    L_lin(i)=length(linear_tra1_s);
    L_dis(i)=length(disord_tra1_s);
end



tra=projected_tra;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

selected_tra_index=find(L_lin>0 & L_dis>0);

length(selected_tra_index)

linear_tra=zeros(size(tra));

k_index=1;
tra_index=1;
for i=1:length(selected_tra_index)
    selected_tra=tra(dk(selected_tra_index(i)):dk(selected_tra_index(i))+lk(selected_tra_index(i))-1,:);
    selected_tra(:,4)=ones(size(selected_tra,1),1)*k_index;
    k_index=k_index+1;
    linear_tra(tra_index:tra_index+lk(selected_tra_index(i))-1,:)=selected_tra;
    tra_index=tra_index+lk(selected_tra_index(i));
end
linear_tra(tra_index:end,:)=[];
linear_tra1=linear_tra;

tra=projected_tra;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

selected_tra_index=find(L_dis<1);

length(selected_tra_index)

linear_tra=zeros(size(tra));

k_index=1;
tra_index=1;
for i=1:length(selected_tra_index)
    selected_tra=tra(dk(selected_tra_index(i)):dk(selected_tra_index(i))+lk(selected_tra_index(i))-1,:);
    selected_tra(:,4)=ones(size(selected_tra,1),1)*k_index;
    k_index=k_index+1;
    linear_tra(tra_index:tra_index+lk(selected_tra_index(i))-1,:)=selected_tra;
    tra_index=tra_index+lk(selected_tra_index(i));
end
linear_tra(tra_index:end,:)=[];
linear_tra2=linear_tra;




tra=projected_tra;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

selected_tra_index=find(L_lin<1);

length(selected_tra_index)

linear_tra=zeros(size(tra));

k_index=1;
tra_index=1;
for i=1:length(selected_tra_index)
    selected_tra=tra(dk(selected_tra_index(i)):dk(selected_tra_index(i))+lk(selected_tra_index(i))-1,:);
    selected_tra(:,4)=ones(size(selected_tra,1),1)*k_index;
    k_index=k_index+1;
    linear_tra(tra_index:tra_index+lk(selected_tra_index(i))-1,:)=selected_tra;
    tra_index=tra_index+lk(selected_tra_index(i));
end
linear_tra(tra_index:end,:)=[];
disord_tra=linear_tra;




tra=linear_tra1;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

Onratio_all=zeros(numtra,1);

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    [linear_tra1_s,disord_tra1_s]=separate_lineartra(selected_tra,3,7);
    
    x=dwelltime(disord_tra1_s);
    y=dwelltime(linear_tra1_s);
    x=x./10;
    y=y./10;


    Onratio_all(i)=sum(y)/(sum(x)+sum(y));
    
end
1-max(disord_tra(:,4))/max(projected_tra(:,4))
max(linear_tra1(:,4))/max(projected_tra(:,4))
max(linear_tra2(:,4))/max(projected_tra(:,4))
mean(Onratio_all)
max(linear_tra1(:,4))+max(linear_tra2(:,4))
