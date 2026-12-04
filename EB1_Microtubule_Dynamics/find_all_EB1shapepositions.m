function Shape_all_pos=find_all_EB1shapepositions(nf,ne)

Shape_all_pos=[];

dir='D:\20240407 BEAS2B EB1 tubacin\tubacin 5uM\Cell9\ND Acquisition 9';
dig=4;

for i=nf:ne
    b=num2str(i);
    while length(b)<dig
        b=strcat(num2str(0),b);
    end
%    name=strcat(dir,b,'_Default_000.tif');
    name=strcat(dir,b,'.tif');
    A=imread(name);
    
Shape_posi=find_EB1shapesizes(A);  



Shape_all_pos=[Shape_all_pos;Shape_posi];
end


end
