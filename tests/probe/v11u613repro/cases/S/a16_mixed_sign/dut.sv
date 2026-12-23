interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  localparam int N = 1;
  localparam int unsigned U = 1;
  ifc x[N+U] (.clk(clk));
  assign o = x[0].d;
endmodule
