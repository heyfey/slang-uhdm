module m(d, o);
  parameter s = 4;
  parameter l = 1;
  input [3:0] d;
  output o;
  wire [s-1:l] w;
endmodule
module top();
  localparam Q = 0;
  m #(.l(32'd0)) u();
endmodule
