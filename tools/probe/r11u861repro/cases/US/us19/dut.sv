module top;
  logic clk;
  logic [7:0] q;
  always @(posedge clk) q <= $my_f;
endmodule
