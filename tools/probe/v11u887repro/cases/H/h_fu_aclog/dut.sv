module m();
  parameter l = 1;
  wire [4:l] w;
endmodule
module top();
  localparam Q = 2;
  m u();
  defparam u.l = $clog2(4);
endmodule
