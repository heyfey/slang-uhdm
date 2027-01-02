module m();
  parameter l = 1;
  wire [4:l] w;
endmodule
module top();
  localparam Q = 2;
  m u();
  defparam u.l = 1 << 1;
endmodule
