package pk;
function automatic int f(); int q[$]; int s; int item; foreach (q[item]) s = s + item; return s; endfunction
endpackage
module top; int x = pk::f(); endmodule
