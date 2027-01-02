module m(d, o);
  parameter s = 4;
  parameter l = 1;
  input [3:0] d;
  output o;
  localparam k = l; wire [k+3:0] w;
endmodule
module top();
  localparam Q = 0;
  m u();
  defparam u.l = 1 - 1;
endmodule
