typedef struct packed { logic [3:0] a; logic b; } S5;
module top (input logic x, input S5 [1:0] b, output logic [3:0] o);
  assign o = x ? b[1].a : 4'd0;
endmodule
