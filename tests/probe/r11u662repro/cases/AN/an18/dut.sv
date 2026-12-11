package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
  typedef enum logic [1:0] {E0, E1, E2} E;
endpackage
import P::*;
module top (input logic x, S5 [1:0] b, logic y, output logic [3:0] o);
  assign o = x ^ y ? b[1].a : 4'd0;
endmodule
