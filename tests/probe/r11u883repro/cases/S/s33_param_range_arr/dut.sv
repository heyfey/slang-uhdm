module t #(parameter W = 8, N = 4) (input clk);
  reg signed [W-1:0] m [N-1:0];
  always @(posedge clk) m[0] <= m[1];
endmodule
