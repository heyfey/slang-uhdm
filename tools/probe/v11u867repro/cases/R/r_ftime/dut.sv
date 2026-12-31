module top(input clk);
  parameter p = 1;
  real r;
  if (p == 1.5ns) begin : g
    wire w;
  end
  always @(posedge clk) if (r == 1.5ns) r = 0;
endmodule
