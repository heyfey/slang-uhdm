module t(input clk);
  reg signed [7:0] m [3:0];
  always @(posedge clk) m[0] <= m[1];
endmodule
