module m(d, o);
  parameter s = 4;
  parameter l = 1;
  input [3:0] d;
  output o;
  wire [s-1:l] w;
endmodule
module top();
  localparam Q = 0;
  m #(.l(1)) u();
  defparam u.l = 32'd0;
endmodule
