module leaf(input logic clk);
  logic [31:0] arr [4];
endmodule
module mid(input logic clk, output logic [31:0] o);
  leaf u(.clk(clk));
  assign o = u.arr[2'd3][31:0];
endmodule
module top(input logic clk, output logic [31:0] o);
  mid m(.clk(clk), .o(o));
endmodule
