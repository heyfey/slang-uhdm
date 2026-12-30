module top;
  logic clk;
  logic [7:0] a;
  assert property (@(posedge clk) $my_f(a) == 1);
endmodule
