package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
endpackage
import P::*;
module c (input logic x, S5 [1:0] b, output logic [3:0] o);
  assign o = x ? b[1].a : 4'd0;
endmodule
module top #(parameter N = 1) (input logic x, input S5 [1:0] b, output logic [3:0] o);
  if (N > 0) begin : g
    c u (.x(x), .b(b), .o(o));
  end
endmodule
