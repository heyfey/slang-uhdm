module prg #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] b);
endmodule
module top;
  logic [3:0] x, y;
  prg u (.a(x), .b(y));
endmodule
