package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
endpackage
import P::*;
module top (input logic x, input S5 b, output logic [3:0] o);
  assign o = x ? b.a : 4'd0;
endmodule
