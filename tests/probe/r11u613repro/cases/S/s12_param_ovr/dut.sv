interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module mid #(parameter int N = 2) (input logic clk, output logic [7:0] o);
  ifc u[N] (.clk(clk));
  assign o = u[0].d;
endmodule
module top (input logic clk, output logic [7:0] o);
  mid #(.N(3)) m (.clk(clk), .o(o));
endmodule
