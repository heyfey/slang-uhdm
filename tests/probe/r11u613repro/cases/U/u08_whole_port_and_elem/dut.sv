interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module sink (ifc.mp p [2], input logic [7:0] v);
  assign p[0].d = v;
  assign p[1].d = v;
endmodule
module child (ifc.mp p, input logic [7:0] v);
  assign p.d = v;
endmodule
module top (input logic clk, input logic [7:0] v, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  ifc w[2] (.clk(clk));
  sink k (.p(u), .v(v));
  child c (.p(w[1]), .v(v));
  assign o = u[1].d ^ w[0].d;
endmodule
