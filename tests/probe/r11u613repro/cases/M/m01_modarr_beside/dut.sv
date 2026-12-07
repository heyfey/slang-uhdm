interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module leaf (input logic clk, output logic [7:0] q);
  assign q = 8'd1;
endmodule
module top (input logic clk, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  leaf l[2] (.clk(clk), .q());
  assign o = u[0].d;
endmodule
