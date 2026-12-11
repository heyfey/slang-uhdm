package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
  typedef enum logic [1:0] {E0, E1, E2} E;
endpackage
import P::*;
module top (input logic x, output logic [3:0] o, S5 [1:0] b);
  assign o = x ? 4'd1 : 4'd0;
  assign b = '0;
endmodule
