interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  assign o = 8'd0;
endmodule
