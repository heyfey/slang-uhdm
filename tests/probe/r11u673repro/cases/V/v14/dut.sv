package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
import p::*;
function automatic void f2(output S [1:0] y);
  S [1:0] l;
  l = '0;
  y = l;
endfunction
module top(output S [1:0] o);
  always_comb f2(o);
endmodule
