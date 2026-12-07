interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module leaf #(parameter int N = 1) (input logic clk, output logic [7:0] o);
  ifc x[N] (.clk(clk));
  assign o = x[0].d;
endmodule
module mid #(parameter int K = 1) (input logic clk, output logic [7:0] o);
  leaf #(.N({2'b10})) l (.clk(clk), .o(o));
endmodule
module top (input logic clk, output logic [7:0] o);
  mid #(.K(3)) u (.clk(clk), .o(o));
endmodule
