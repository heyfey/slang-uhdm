module leaf(output logic [3:0] o);
  assign o = top.u2.arr[1][3:0];
endmodule
module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u2(.clk(clk));
  leaf l(.o(o));
endmodule
