interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module mid (input logic clk, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  assign o = u[1].d;
endmodule
module top (input logic clk, output logic [7:0] o);
  mid m (.clk(clk), .o(o));
endmodule
