module m();
  parameter l = 1;
  wire [l:0] w;
endmodule
module top();
  localparam Q = 2;
  m u();
  defparam u.l = 4'd2;
endmodule
