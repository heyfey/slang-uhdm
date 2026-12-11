package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
endpackage
import P::*;
module c (input logic x, S5 [1:0] b, output logic [3:0] o);
  assign o = x ? b[1].a : 4'd0;
endmodule
module top (input logic x, input S5 [1:0] b, output logic [3:0] o1, o2);
  c u1 (.x(x), .b(b), .o(o1));
  c u2 (.x(x), .b(b), .o(o2));
endmodule
