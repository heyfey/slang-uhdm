module t(input clk);
  logic signed [1:0][7:0] m;
  always @(posedge clk) m <= m;
endmodule
