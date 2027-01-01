module t(input clk);
  reg signed m [3:0];
  always @(posedge clk) m[0] <= m[1];
endmodule
