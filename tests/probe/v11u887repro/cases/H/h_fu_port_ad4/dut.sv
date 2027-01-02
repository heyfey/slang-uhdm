module m(d);
  parameter l = 1;
  input [4:l] d;
endmodule
module top();
  localparam Q = 2;
  m u();
  defparam u.l = 4'd2;
endmodule
