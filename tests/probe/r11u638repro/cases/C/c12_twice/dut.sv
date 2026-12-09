localparam int W = 4;
typedef logic [W-1:0] T;
module top(input T [1:0] x, input T [2:0] z, output logic o);
  assign o = x[0][0] ^ z[0][0];
endmodule
