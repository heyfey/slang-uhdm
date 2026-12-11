package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
  typedef enum logic [1:0] {E0, E1, E2} E;
endpackage
import P::*;
module top (input logic x, S5 [1:0] b, output logic [3:0] o);
  logic w;
  assign w = x;
  assign o = w ? b[1].a : 4'd0;
endmodule
