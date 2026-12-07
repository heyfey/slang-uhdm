parameter int UN = 2;
interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  ifc u[UN] (.clk(clk));
  assign o = u[0].d;
endmodule
