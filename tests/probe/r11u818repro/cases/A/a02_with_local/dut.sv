package pk;
function automatic int f(); int q[$]; int s; int item; s = q.sum() with (item); return s; endfunction
endpackage
module top; int x = pk::f(); endmodule
