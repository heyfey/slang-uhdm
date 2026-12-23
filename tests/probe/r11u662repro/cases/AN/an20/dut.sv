package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
  typedef struct packed { bit [3:0] a; logic b; } B5;
endpackage
import P::*;
module top (S5 [1:0] b, input logic x, output logic [3:0] o);
  assign o = x ? b[1].a : 4'd0;
endmodule
