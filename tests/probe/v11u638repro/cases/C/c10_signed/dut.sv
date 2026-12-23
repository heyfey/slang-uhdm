localparam int W = 4;
typedef logic signed [W-1:0] T;
module top(input T [1:0] x, output logic o);
  assign o = x[0][0];
endmodule
