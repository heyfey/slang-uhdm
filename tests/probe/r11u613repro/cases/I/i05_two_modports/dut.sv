interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
  modport sp (input clk, input d);
endinterface
module top (input logic clk, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  assign o = u[0].d;
endmodule
