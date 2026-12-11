package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
endpackage
import P::*;
module top (input logic x, logic [4:0] b, output logic [3:0] o);
  assign o = x ? b[3:0] : 4'd0;
endmodule
