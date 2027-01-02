module m(d);
  parameter s = 4;
  parameter int l = 1;
  input [s-1:l] d;
endmodule

module top();
  m u();
  defparam u.l = 0;
endmodule
