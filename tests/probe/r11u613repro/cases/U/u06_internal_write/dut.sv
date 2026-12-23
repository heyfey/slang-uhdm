interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, input logic [7:0] v, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  assign u[0].d = v;
  assign u[1].d = u[0].d;
  assign o = u[1].d;
endmodule
