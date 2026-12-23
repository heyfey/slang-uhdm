interface ifc #(parameter int R = 2) (input logic [3:0] a);
  logic [3:0] m [R:0];
  assign m[0] = a;
endinterface
module top(input logic [3:0] a, output logic [3:0] o);
  ifc i(.a(a));
  assign o = i.m[0];
endmodule
