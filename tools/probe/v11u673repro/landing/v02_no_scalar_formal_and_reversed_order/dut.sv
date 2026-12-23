package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef struct packed { logic c; } T;
endpackage
import p::*;
function automatic void f2(output S [1:0] y);
  y = '0;
endfunction
function automatic void f1(output S x);
  x = '0;
endfunction
function automatic void f3(output T [1:0] z);
  z = '0;
endfunction
module top(output S [1:0] o, output T [1:0] z);
  always_comb f2(o);
  always_comb f3(z);
endmodule
