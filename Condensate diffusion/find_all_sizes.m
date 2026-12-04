function Size_pos=find_all_sizes(A)
background = imopen(A,strel('disk',20));
A1 =A - background;
A2=bpassc(A1,1,8);
A3=A2;

A3(A3<24)=0;     %%first threshold
A4=bpassc(A3,1,8);
qd_average=[0.0500000000000000,0.472870804501588,1.00000000000000,0.472870804501588,0.0500000000000000;0.472870804501588,4.47213595499958,9.45741609003176,4.47213595499958,0.472870804501588;1.00000000000000,9.45741609003176,20,9.45741609003176,1.00000000000000;0.472870804501588,4.47213595499958,9.45741609003176,4.47213595499958,0.472870804501588;0.0500000000000000,0.472870804501588,1.00000000000000,0.472870804501588,0.0500000000000000];

A5=1000*normxcorr2(qd_average,A4);
A5(A5<0)=0;

pk_c=pkfnd(A5,500,5);   %pixel level position
pk_c1(:,1:2)=pk_c(:,1:2)-2;

%%pk1=cntrd(A5,pk,5); 
%%pk1(:,1:2)=pk1(:,1:2)-2;

%Positions saved in pk1;

B=A2;

% B(B<4)=0;  %%%second threshold for DCP1A
% B(B>4)=1;

B(B<12)=0;  %%%second threshold
B(B>12)=1;

Size=zeros(length(pk_c1),4);

for n=1:length(pk_c1)
x=pk_c1(n,2);
y=pk_c1(n,1);


i=1;l=1;
while 1
test=(B(x-i,y)+B(x+i,y)+B(x,y-i)+B(x,y+i))/4;
if test>0.3
i=i+1;
l=l+1;
else 
break
end
end

if x-l-1<1 | x+l+1>703 | y-l-1<1 | y+l+1>703
    Size(n,:)=0;

else

zoomedin=B((x-l):(x+l),(y-l):(y+l));
indices = find(zoomedin);ll=length(indices);
Size(n,1)=sqrt(ll*0.123*0.123/pi)*2; %% apparent diameter
Size(n,2)=A(x,y); %% Center intesnsity
Size(n,3)=(A(x-l-1,y)+A(x-l-1,y-1)+A(x-l-1,y+1)+A(x+l+1,y)+A(x+l+1,y-1)+A(x+l+1,y+1)+A(x-1,y-l-1)+A(x+1,y-l-1)+A(x,y-l-1)+A(x-1,y+l+1)+A(x+1,y+l+1)+A(x,y+l+1))/12;
Size(n,4)=Size(n,2)./Size(n,3);
end
end
Size_pos=Size(:,[1,2,3,4]);
