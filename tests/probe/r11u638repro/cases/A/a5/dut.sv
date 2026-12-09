localparam int N = 2, W = 4;
typedef logic [W-1:0] T;
module top(input logic [N-1:0][W-1:0] y, output logic o);
  T [N-1:0] x;
  assign x = y;
  assign o = x[0][0];
endmodule
