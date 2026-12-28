module top (input logic a, b, c, clk);
  assert property (@(posedge clk) ##[1:2] b);
endmodule
