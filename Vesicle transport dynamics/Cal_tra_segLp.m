tra=linear_tra1_all_doxo;

k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra



SegLp_tra=zeros(numtra,1);


for i=1:length(dk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    [linear_tra1_s,disord_tra1_s]=separate_lineartra(selected_tra,3,7);
    
 
 [SegLp]=cal_SegLp(linear_tra1_s);
 
 SegLp_tra(i)=mean(SegLp);
 
 
 
    end
   
