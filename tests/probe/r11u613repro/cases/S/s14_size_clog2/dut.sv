interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  ifc u[$clog2(4)] (.clk(clk));
  assign o = u[0].d;
endmodule
