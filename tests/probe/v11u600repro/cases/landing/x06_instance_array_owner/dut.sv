interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d);
  modport s(input clk, input d);
endinterface
module subs(bus.s p);
  logic x;
  assign x = p.d[0];
endmodule
module top(input logic clk);
  bus i(.clk(clk));
  subs u[1:0](.p(i));
endmodule
