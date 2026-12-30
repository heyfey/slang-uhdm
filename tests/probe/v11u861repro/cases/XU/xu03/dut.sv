module top;
  logic clk;
  logic [7:0] a, x;
  always_ff @(posedge clk) x <= $my_f(a);
endmodule
