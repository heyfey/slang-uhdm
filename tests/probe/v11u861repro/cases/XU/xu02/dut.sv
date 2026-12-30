module top;
  logic clk;
  logic [7:0] a;
  always @(posedge clk) $my_t(a);
endmodule
