module top();
  parameter p = 1'b0;
  if ((p ? 1.5 : 0.0) > 1) begin : g
    wire w;
  end
endmodule
