module top(input clk);
  parameter p = 1;
  real r;
  if (p == 1e-3) begin : g
    wire w;
  end
  always @(posedge clk) if (r == 1e-3) r = 0;
endmodule
