module c(input clk);
  reg signed [7:0] m [1:0];
  always @(posedge clk) m[0] <= m[1];
endmodule
module t(input clk);
  c u1(clk);
  c u2(clk);
endmodule
