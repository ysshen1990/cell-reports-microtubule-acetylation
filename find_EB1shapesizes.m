function Shape_pos=find_EB1shapesizes(A)

background = imopen(A,strel('disk',20));
A1 =A - background;
A2=bpassc(A1,1,8);
A3=A2;

A3(A3<20)=0;     %%first threshold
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

B(B<10)=0;  %%%second threshold
B(B>1)=1;

Shape_pos=zeros(length(pk_c1),3);

for n=1:length(pk_c1)
x=pk_c1(n,2);
y=pk_c1(n,1);

if x-16<1 | x+16>512 | y-16<1 | y+16>512
   % if x-10<1 | x+10>222 | y-10<1 | y+10>185
    Shape_pos(n,:)=0;

else

zoomedin=B((x-16):(x+16),(y-16):(y+16));  %% cut one image with 21 pixel width
m= bwconncomp(zoomedin,8); %% identify how many objects are there
MaxL=regionprops(m, 'MajorAxisLength');  %% cal major axis
MinL=regionprops(m, 'MinorAxisLength');  %% cal minor axis length
Center=regionprops(m, 'Centroid');  %% cal objects center

MaxL1=MaxL.MajorAxisLength;
MaxL1=transpose(MaxL1);
MinL1=MinL.MinorAxisLength;
MinL1=transpose(MinL1);
Center1=Center.Centroid;
Center_f=zeros(length(Center1)/2,2);
for i=1:length(Center1)/2
    Center_f(i,1)=Center1(1,2*i-1);
    Center_f(i,2)=Center1(1,2*i);
end   %%% access the data in the structure, cal long axis, short axis, and the center of them

dis_x=Center_f(:,1)-x;
dis_y=Center_f(:,2)-y;
distance=sqrt(dis_x.^2+dis_y.^2);
distance=distance-min(distance);

MaxL2=MaxL1(distance==0);
MinL2=MinL1(distance==0); %%% obtain the right length for the object

Shape_pos(n,1)=MaxL2;
Shape_pos(n,2)=MinL2;
Shape_pos(n,3)=(MaxL2-MinL2)./MinL2;

end
end
