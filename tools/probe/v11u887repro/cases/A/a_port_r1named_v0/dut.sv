module m(d, o);
  parameter s = 4;
  parameter l = 1;
  input [3:0] d;
  output o;
  n c(.x(l));
endmodule
module n(input [31:0] x);
endmodule
module top();
  localparam Q = 0;
  m #(.l(0)) u();
endmodule
