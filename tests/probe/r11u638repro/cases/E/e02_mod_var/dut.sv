module top(input logic [7:0] y, output logic o);
  localparam int W = 4;
  typedef logic [W-1:0] T;
  T [1:0] x;
  assign x = y;
  assign o = x[0][0];
endmodule
