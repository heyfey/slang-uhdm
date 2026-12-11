package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
endpackage
import P::*;
module c (input logic x, S5 [1:0] b, output logic [3:0] o);
  assign o = x ? b[1].a : 4'd0;
endmodule
module top (input logic x, input S5 [1:0] b, output logic [3:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    c u (.x(x), .b(b), .o(o[i]));
  end
endmodule
