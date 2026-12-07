interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module sub (ifc.mp p [2], output logic [7:0] o);
  ifc z[2] (.clk(p[0].clk));
  assign o = z[0].d ^ p[1].d;
endmodule
module top (input logic clk, output logic [7:0] o);
  ifc a[2] (.clk(clk));
  sub s (.p(a), .o(o));
endmodule
