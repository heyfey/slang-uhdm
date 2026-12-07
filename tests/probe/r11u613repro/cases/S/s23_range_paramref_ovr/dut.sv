interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module mid #(parameter int N = 0) (input logic clk, output logic [7:0] o);
  ifc u[N:0] (.clk(clk));
  assign o = u[0].d;
endmodule
module top (input logic clk, output logic [7:0] o);
  mid #(.N(1)) m (.clk(clk), .o(o));
endmodule
