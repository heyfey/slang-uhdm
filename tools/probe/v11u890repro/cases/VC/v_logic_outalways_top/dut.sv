typedef logic [3:0] t_t;
module t(input c, input [3:0] a, output t_t y);
  always @(posedge c) y <= a;
endmodule
