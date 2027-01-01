module t(input clk);
  reg signed [7:0] m;
  always @(posedge clk) m <= m;
endmodule
