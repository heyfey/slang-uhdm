package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
import p::*;
function automatic void f2(S [1:0] y);
endfunction
module top(input S [1:0] i);
  always_comb f2(i);
endmodule
