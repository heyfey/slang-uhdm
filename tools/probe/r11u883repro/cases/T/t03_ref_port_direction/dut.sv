module sub(input clk, ref int vr);
  always @(posedge clk) vr <= 1;
endmodule
module t(input clk);
  int v;
  sub u(.clk(clk), .vr(v));
endmodule
