interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module mid (input logic clk, output logic [7:0] o);
  ifc u[2] (.clk(clk));
  assign o = u[1].d;
endmodule
module top (input logic clk, output logic [7:0] o1, output logic [7:0] o2);
  mid m1 (.clk(clk), .o(o1));
  mid m2 (.clk(clk), .o(o2));
endmodule
