interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  typedef logic [1:0] t2;
  ifc x[$bits(t2)] (.clk(clk));
  assign o = x[0].d;
endmodule
