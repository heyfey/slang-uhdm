module m();
  parameter l = 1;
  wire [4:l] w;
endmodule
module top();
  m u();
  defparam u.l = 0 + 4'd2;
endmodule
