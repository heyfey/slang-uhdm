interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  localparam int N = 2;
  localparam int M = 1;
  ifc x[N+M-1] (.clk(clk));
  assign o = x[0].d;
endmodule
