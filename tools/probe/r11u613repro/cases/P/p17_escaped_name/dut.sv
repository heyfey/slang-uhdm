interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  ifc \arr$x [2] (.clk(clk));
  assign o = \arr$x [0].d;
endmodule
