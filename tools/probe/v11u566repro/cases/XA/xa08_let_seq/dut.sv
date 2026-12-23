module top;
  logic clk, a, b;
  let l(x = 1, y = 2) = x + y;
  sequence s(x = 1'b1, y);
    x ##1 y;
  endsequence
  int r;
  initial r = l(, 3);
  assert property (@(posedge clk) s(, b));
endmodule
