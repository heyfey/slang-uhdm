interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  ifc a[2] (.clk(clk));
  ifc b[3] (.clk(clk));
  assign o = a[0].d ^ b[2].d;
endmodule
