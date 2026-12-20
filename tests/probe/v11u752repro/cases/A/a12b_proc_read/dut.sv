module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, input logic [3:0] d, output logic [3:0] q);
  sub u(.clk(clk));
  always_comb q = u.arr[1][3:0];
endmodule
