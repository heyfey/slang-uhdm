module t(input clk);
  typedef logic signed [7:0] a_t [3:0];
  a_t m;
  always @(posedge clk) m[0] <= m[1];
endmodule
