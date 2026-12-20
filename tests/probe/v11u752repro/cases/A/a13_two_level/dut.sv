module leaf(input logic clk);
  logic [31:0] arr [4];
endmodule
module sub(input logic clk);
  leaf v(.clk(clk));
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  assign o = u.v.arr[3][7:4];
endmodule
