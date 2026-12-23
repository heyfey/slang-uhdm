localparam int W = 8;
typedef logic [$clog2(W):0] T;
module top(input T [1:0] x, output logic o);
  assign o = x[0][0];
endmodule
