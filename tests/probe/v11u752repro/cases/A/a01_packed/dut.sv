module sub(input logic clk);
  logic [3:0][7:0] arr [4];
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  assign o = u.arr[1][2][3:0];
endmodule
