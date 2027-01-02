module m();
  parameter s = 4;
  parameter l = 1;
  logic [s-1:l] d;
endmodule

module top();
  m u();
  defparam u.l = 0;
endmodule
