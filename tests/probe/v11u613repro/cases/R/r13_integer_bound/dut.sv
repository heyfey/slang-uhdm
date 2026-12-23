interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  localparam integer I = 1;
  ifc x[I:0] (.clk(clk));
  assign o = x[0].d;
endmodule
