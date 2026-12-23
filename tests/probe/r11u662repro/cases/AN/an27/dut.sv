package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
endpackage
import P::*;
module top (input logic x, S5 [1:0] b, S5 [1:0] c, output logic [3:0] o);
  assign o = x ? b[1].a ^ c[0].a : 4'd0;
endmodule
