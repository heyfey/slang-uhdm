module sub(input logic clk);
  logic [31:0] arr [1:4];
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  assign o = u.arr[2][7:4];
endmodule
