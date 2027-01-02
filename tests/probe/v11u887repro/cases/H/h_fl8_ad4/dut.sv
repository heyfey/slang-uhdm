module m();
  parameter [7:0] l = 1;
  wire [4:l] w;
endmodule
module top();
  localparam Q = 2;
  m u();
  defparam u.l = 4'd2;
endmodule
