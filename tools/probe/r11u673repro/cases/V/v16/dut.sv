package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
import p::*;
typedef S A;
function automatic void f2(output A [1:0] y);
  y = '0;
endfunction
module top(output A [1:0] o);
  always_comb f2(o);
endmodule
