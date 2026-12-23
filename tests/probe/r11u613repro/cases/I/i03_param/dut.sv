interface ifc #(parameter int W = 8) (input logic clk);
  logic [W-1:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  assign o = u[0].d;
endmodule
