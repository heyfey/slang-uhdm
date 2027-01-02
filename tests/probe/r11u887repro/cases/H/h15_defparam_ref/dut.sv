module m(d);
  parameter s = 4;
  parameter l = 1;
  input [s-1:l] d;
endmodule

module top();
  parameter P = 0;
  m u();
  defparam u.l = P;
endmodule
