module m();
  parameter l = 1;
  wire [4:l] w;
endmodule
module top();
  if (1) begin : gi
    m u();
  end
  defparam gi.u.l = 8'd1 + 4'd1;
endmodule
