module top(input clk);
  parameter p = 1;
  if (p == 0.0) begin : g
    wire w;
  end
endmodule
