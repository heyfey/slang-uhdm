module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, input logic [1:0] sel, output logic [3:0] o);
  sub u(.clk(clk));
  assign o = u.arr[sel][3:0];
endmodule
