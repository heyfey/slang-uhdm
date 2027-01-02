module m();
  parameter l = 1;
  wire w [l:5];
endmodule
module top();
  localparam Q = 2;
  m u();
  defparam u.l = 0;
endmodule
