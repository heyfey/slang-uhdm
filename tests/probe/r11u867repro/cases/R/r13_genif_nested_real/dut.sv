module top();
  parameter p = 1'b0;
  if ((p + 0.5) > 2.25) begin : g
    wire w;
  end
endmodule
