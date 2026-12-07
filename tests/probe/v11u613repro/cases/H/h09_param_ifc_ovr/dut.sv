interface ifp #(parameter int W = 8) (input logic clk);
  logic [W-1:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [3:0] o);
  ifp #(.W(4)) x[2] (.clk(clk));
  assign o = x[1].d;
endmodule
