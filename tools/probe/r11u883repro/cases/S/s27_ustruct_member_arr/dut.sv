module t(input clk);
  struct { logic signed [7:0] a [1:0]; } m;
  always @(posedge clk) m.a[0] <= m.a[1];
endmodule
