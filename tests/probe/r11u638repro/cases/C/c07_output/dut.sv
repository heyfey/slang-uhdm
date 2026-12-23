localparam int W = 4;
typedef logic [W-1:0] T;
module top(input logic [7:0] y, output T [1:0] x);
  assign x = y;
endmodule
