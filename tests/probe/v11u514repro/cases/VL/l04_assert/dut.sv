module top(input logic clk, a, b);
  let both(x, y) = x && y;
  assert property (@(posedge clk) both(a, b));
endmodule
