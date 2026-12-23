package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
import p::*;
function automatic logic f2(input S [1:0] y);
  return y[0].a;
endfunction
module top(input S [1:0] i, output logic o);
  assign o = f2(i);
endmodule
