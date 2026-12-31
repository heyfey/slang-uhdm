module top(input clk);
  parameter p = 1;
  if (p == 1.0e300) begin : g
    wire w;
  end
endmodule
