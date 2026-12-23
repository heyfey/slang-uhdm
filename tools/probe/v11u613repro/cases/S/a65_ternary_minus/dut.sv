interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  localparam int N = 2;
  ifc x[(N>1?3:1)-1] (.clk(clk));
  assign o = x[0].d;
endmodule
