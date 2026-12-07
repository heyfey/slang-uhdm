interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top #(parameter int N = 2) (input logic clk, output logic [7:0] o);
  ifc u[N-1:N-2] (.clk(clk));
  assign o = u[0].d;
endmodule
