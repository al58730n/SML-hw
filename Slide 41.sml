fun apply(f,L) =
    if (L=[]) then []
    else f(hd(L))::(apply(f,tl(L)));

fun square(x) = (x:int)*x;

square(2);
square(0);
square(~3);

apply(square,[2,3,4]);
apply(square,[0,~2]);
apply(square,[]);
