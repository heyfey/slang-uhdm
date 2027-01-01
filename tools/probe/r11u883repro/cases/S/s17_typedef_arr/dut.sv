module t(input clk);
  typedef logic signed [7:0] b_t;
  b_t m [3:0];
  always @(posedge clk) m[0] <= m[1];
endmodule
