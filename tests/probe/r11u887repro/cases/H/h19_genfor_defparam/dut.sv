module m(d);
  parameter s = 4;
  parameter l = 1;
  input [s-1:l] d;
endmodule

module top();
  for (genvar i = 0; i < 3; i++) begin : g
    m u();
  end
  defparam g[1].u.l = 0;
endmodule
