module t(input clk);
  reg unsigned [7:0] m [3:0];
  always @(posedge clk) m[0] <= m[1];
endmodule
