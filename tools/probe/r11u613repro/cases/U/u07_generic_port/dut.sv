interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module gen (interface p, input logic [7:0] v);
  assign p.d = v;
endmodule
module top (input logic clk, input logic [7:0] v, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  gen c0 (.p(u[0]), .v(v));
  assign o = u[0].d;
endmodule
