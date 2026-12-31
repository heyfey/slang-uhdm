module top;
  parameter p = 1;
  if ((p > 0 ? 1.5 : 2.5) > 1.0) begin : g
    wire w;
  end
endmodule
