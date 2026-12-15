fun concat(x,y) = if x=[] then y
    else hd(x)::concat(tl(x),y);

concat([],[]);
concat([],[4]);
concat([4],[]);

[1,2] @ [3];
[] @ [4];
[4] @ [];
