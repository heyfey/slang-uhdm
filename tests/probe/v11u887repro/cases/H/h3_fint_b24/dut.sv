module m();
  parameter int l = 1;
  wire [4:l] w;
endmodule
module top();
  m u();
  defparam u.l = 4'd15 + 4'd1;
endmodule
