function Size_pos=find_all_sizepositions(nf,ne)
Size_pos=[];

dir='D:\Data\20250627 BEAS2B DCP1A Doxo treat\control\Cell14\ND Acquisition 14';
dig=4;

for i=nf:ne
    b=num2str(i);
    while length(b)<dig
        b=strcat(num2str(0),b);
    end
%    name=strcat(dir,b,'_Default_000.tif');
    name=strcat(dir,b,'.tif');
    A=imread(name);
    
Size_posi=find_all_sizes(A);


Size_pos=[Size_pos;Size_posi];
end


end
