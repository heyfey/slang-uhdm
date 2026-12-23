interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  localparam int unsigned N = 2;
  ifc x[(N)] (.clk(clk));
  assign o = x[0].d;
endmodule
