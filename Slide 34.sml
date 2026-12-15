fun doubleall(L) =
    if L=[] then []
    else (2*hd(L))::doubleall(tl(L));

doubleall[1,3,5,7];
doubleall[0,~2,4];
doubleall[];
