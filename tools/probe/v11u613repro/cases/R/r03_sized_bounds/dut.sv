interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  ifc x[4'd1:4'd0] (.clk(clk));
  assign o = x[0].d;
endmodule
