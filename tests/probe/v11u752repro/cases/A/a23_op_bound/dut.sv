module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top #(parameter int W = 4)(input logic clk, output logic [3:0] p);
  sub u(.clk(clk));
  assign p = u.arr[1][W-1:0];
endmodule
