interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
interface wrap (input logic clk);
  logic v;
endinterface
module top (input logic clk, output logic [7:0] o);
  wrap w[2] (.clk(clk));
  ifc x[2] (.clk(w[0].clk));
  assign o = x[0].d;
endmodule
