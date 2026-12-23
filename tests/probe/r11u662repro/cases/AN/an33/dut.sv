package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
endpackage
import P::*;
module top (input logic x, input S5 [1:0] b, output logic [3:0] o);
  logic w;
  assign w = x;
  assign o = w ? b[1].a : 4'd0;
endmodule
