module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, input logic [3:0] d);
  sub u(.clk(clk));
  always_comb u.arr[1][3:0] = d;
endmodule
