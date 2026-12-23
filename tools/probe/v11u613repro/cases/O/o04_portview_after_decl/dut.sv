interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module sub (input logic clk, ifc p [2], output logic [7:0] o);
  ifc z[3] (.clk(clk));
  ifc y[1] (.clk(clk));
  assign o = z[0].d ^ p[1].d ^ y[0].d;
endmodule
module top (input logic clk, output logic [7:0] o);
  ifc a[2] (.clk(clk));
  sub s (.clk(clk), .p(a), .o(o));
endmodule
