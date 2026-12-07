interface ifc (input logic clk);
  logic [7:0] d;
endinterface
module mid #(parameter int P = 1) (input logic clk, output logic [7:0] o);
  ifc u[P+1] (.clk(clk));
  assign o = u[0].d;
endmodule
module top (input logic clk, output logic [7:0] o);
  mid #(.P(2)) m (.clk(clk), .o(o));
endmodule
