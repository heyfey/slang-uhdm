// always_ff writes p.d[w][k] with variable indices and a clock from the interface
interface ifc; logic clk; logic [3:0] d [2][2]; modport w(input clk, output d); endinterface
module wr(ifc.w p, input logic [3:0] a, input logic [0:0] w, input logic [0:0] k);
  always_ff @(posedge p.clk) p.d[w][k] <= a;
endmodule
module top(input logic clk, input logic [3:0] a, input logic w, k, output logic [3:0] y);
  ifc i(); wr u(.p(i.w), .a(a), .w(w), .k(k));
  assign i.clk = clk;
  assign y = i.d[1][0];
endmodule
