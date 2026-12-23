package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef S [1:0] S2;
endpackage
import p::*;
function automatic void f2(output S2 y, output S [3:0] z);
  y = '0; z = '0;
endfunction
module top(output S2 o, output S [3:0] w);
  always_comb f2(o, w);
endmodule
