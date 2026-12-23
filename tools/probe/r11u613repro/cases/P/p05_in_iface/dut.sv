interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
interface outer (input logic clk);
  ifc u[2] (.clk(clk));
endinterface
module top (input logic clk, output logic [7:0] o);
  outer x (.clk(clk));
  assign o = x.u[0].d;
endmodule
