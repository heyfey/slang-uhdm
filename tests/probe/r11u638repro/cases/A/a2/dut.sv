localparam int N = 2, W = 4;
typedef logic [W-1:0] T;
module top(input T [N-1:0][1:0] x, output logic o);
  assign o = x[0][0][0];
endmodule
