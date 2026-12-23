package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
endpackage
import p::*;
function automatic void f1(output S x);
  x = '0;
endfunction
module top(output S [1:0] o);
  function automatic void f2(output S [1:0] y);
    y = '0;
  endfunction
  always_comb f2(o);
endmodule
