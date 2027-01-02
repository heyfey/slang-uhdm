module m();
  parameter l = 1;
  wire [4:l] w;
endmodule
module top();
  for (genvar i = 0; i < 3; i++) begin : g
    m u();
  end
  defparam g[1].u.l = 4'd2;
endmodule
