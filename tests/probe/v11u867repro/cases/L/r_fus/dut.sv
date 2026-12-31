module top(input clk);
  parameter p = 1;
  real r;
  if (p == 1_0.0_1) begin : g
    wire w;
  end
  always @(posedge clk) if (r == 1_0.0_1) r = 0;
endmodule
