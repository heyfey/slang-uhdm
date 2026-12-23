module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, output logic [3:0] o, output logic [3:0] p);
  sub u(.clk(clk));
  assign o = u.arr[1][2 +: 4];
  assign p = u.arr[2][9 -: 4];
endmodule
