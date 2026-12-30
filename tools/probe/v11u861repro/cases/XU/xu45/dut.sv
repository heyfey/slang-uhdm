module top;
  logic clk;
  logic [7:0] a;
  initial @(posedge $my_f(clk)) a = 0;
endmodule
