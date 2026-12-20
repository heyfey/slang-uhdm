module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u [2] (.clk(clk));
  assign o = u[1].arr[2][3:0];
endmodule
