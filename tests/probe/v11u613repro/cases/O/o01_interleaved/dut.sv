interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module m (input logic clk, output logic q);
  assign q = clk;
endmodule
module top (input logic clk, output logic [7:0] o, output logic q);
  ifc a[2] (.clk(clk));
  ifc s (.clk(clk));
  m mm[2] (.clk(clk), .q());
  ifc b[2] (.clk(clk));
  m one (.clk(clk), .q(q));
  ifc c (.clk(clk));
  assign o = a[0].d ^ b[1].d ^ s.d ^ c.d;
endmodule
