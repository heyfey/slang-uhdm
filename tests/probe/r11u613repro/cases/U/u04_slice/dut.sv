interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module sink (ifc.mp p [2], input logic [7:0] v);
  assign p[0].d = v;
  assign p[1].d = v;
endmodule
module top (input logic clk, input logic [7:0] v, output logic [7:0] o);
  ifc u[4] (.clk(clk));
  sink k (.p(u[1:2]), .v(v));
  assign o = u[1].d;
endmodule
