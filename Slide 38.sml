fun reverse(nil) = nil
| reverse(x::xs) = reverse(xs) @ [x];

reverse[1,2,3];
reverse[1.2,2.3,3.4];
reverse([] : int list);
