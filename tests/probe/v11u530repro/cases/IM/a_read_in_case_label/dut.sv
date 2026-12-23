// v11u530 attack IM: a wide imported parameter's member used as a case label in always_comb
package kp;
  typedef struct packed { logic [95:0] P; logic [7:0] q; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443), q: 8'h7};
endpackage
module top(input logic [7:0] i, output logic o);
  import kp::*;
  always_comb case (i) A.q: o = 1; default: o = 0; endcase
endmodule
