module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  always_comb o = u.arr[1][3:0];
endmodule
