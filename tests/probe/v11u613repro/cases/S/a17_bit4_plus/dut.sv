interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  localparam bit [3:0] N = 1;
  ifc x[N+1] (.clk(clk));
  assign o = x[0].d;
endmodule
