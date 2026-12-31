module top(input clk);
  parameter p = 1;
  real r;
  if (p == 0.30000000000000004) begin : g
    wire w;
  end
  always @(posedge clk) if (r == 0.30000000000000004) r = 0;
endmodule
