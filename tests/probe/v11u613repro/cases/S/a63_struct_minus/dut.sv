interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  typedef struct packed { int a; int b; } s_t;
  localparam s_t SP = '{a:3, b:3};
  ifc x[SP.a-1] (.clk(clk));
  assign o = x[0].d;
endmodule
