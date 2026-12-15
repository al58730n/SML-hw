fun length(L) =
    if (L=nil) then 0
    else 1+length(tl(L));

length[1,2,3];
length[[5],[4],[3],[2,1]];
length[];
