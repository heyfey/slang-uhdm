interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
package pk; localparam int N = 3; endpackage
module top (input logic clk, output logic [7:0] o);
  ifc x[pk::N-1] (.clk(clk));
  assign o = x[0].d;
endmodule
