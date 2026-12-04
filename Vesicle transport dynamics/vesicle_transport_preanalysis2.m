tra=linear_tra1;% This function determins pause frequncy in linear_tra1;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

pausefre=zeros(numtra,1);


for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    [linear_tra1_s,disord_tra1_s]=separate_lineartra(selected_tra,3,7);
    pausefre(i)=max(disord_tra1_s(:,4))/(length(selected_tra)*0.1);
    
end
mean(pausefre)
length(pausefre)
