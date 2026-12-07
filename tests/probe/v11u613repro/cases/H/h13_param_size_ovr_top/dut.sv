interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module leaf #(parameter N = 2) (input logic clk, output logic [7:0] o);
  ifc x[N] (.clk(clk));
  assign o = x[0].d;
endmodule
module top (input logic clk, output logic [7:0] o, output logic [7:0] p);
  leaf #(3) a (.clk(clk), .o(o));
  leaf b (.clk(clk), .o(p));
endmodule
