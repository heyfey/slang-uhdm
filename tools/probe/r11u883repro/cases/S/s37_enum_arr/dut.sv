module t(input clk);
  enum {LO, HI} m [3:0];
  always @(posedge clk) m[0] <= m[1];
endmodule
