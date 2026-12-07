interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module mid (ifc.mp p [2], input logic clk, input logic [7:0] v);
  ifc loc[2] (.clk(clk));
  assign p[0].d = v;
  assign p[1].d = loc[0].d;
endmodule
module top (input logic clk, input logic [7:0] v, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  mid k (.p(u), .clk(clk), .v(v));
  assign o = u[1].d;
endmodule
