module t(input clk);
  reg signed [7:0] m [3:0], n;
  always @(posedge clk) m[0] <= n;
endmodule
