module m();
  parameter l = 1;
  wire [4:l] w;
endmodule
module top();
  m u();
  defparam u.l = 8'd1 + 4'd1;
endmodule
