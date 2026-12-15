fun reverse(L) =
    if L = nil then nil
    else reverse(tl(L)) @ [hd(L)];

reverse [1,2,3];
reverse nil;
reverse [5,10,15,20];
