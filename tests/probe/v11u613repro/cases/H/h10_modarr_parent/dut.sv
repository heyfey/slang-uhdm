interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module leaf (input logic clk, output logic [7:0] o);
  ifc x[2] (.clk(clk));
  assign o = x[0].d;
endmodule
module top (input logic clk, output logic [7:0] o [2]);
  leaf l[2] (.clk(clk), .o(o));
endmodule
