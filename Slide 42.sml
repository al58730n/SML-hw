fun apply(f,L) =
    if (L=[]) then []
    else f(hd(L))::(apply(f,tl(L)));

fun double(x) = 2*x;

apply(double,[1,3,5,7]);
apply(double,[0,~2]);
apply(double,[]);
