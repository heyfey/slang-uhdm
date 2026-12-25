`define D ifc u_i (.c(pi));
interface ifc(input logic c);
  logic v;
endinterface
module top(input logic pi);
`D
endmodule
