module m();
  parameter l = 1;
  for (genvar i = 0; i < 3; i++) begin : g
    wire [4:l] w;
  end
endmodule
module top();
  m u();
  m v();
  defparam u.l = 16'h0002;
endmodule
