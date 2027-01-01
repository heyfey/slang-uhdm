module t(input clk);
  logic signed [7:0] m [3:0];
  always @(posedge clk) m[0] <= m[1];
endmodule
