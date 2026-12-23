module leaf(input logic clk);
  logic [31:0] arr [4];
endmodule
module mid(input logic clk, output logic [7:0] o);
  leaf u(.clk(clk));
  assign o = u.arr['h2][7:0];
endmodule
module top(input logic clk, output logic [7:0] o, output logic [7:0] p);
  mid m(.clk(clk), .o(o));
  mid n(.clk(clk), .o(p));
endmodule
