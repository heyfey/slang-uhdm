interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  logic v;
  modport m(input clk, output d, v);
  modport s(input d, v);
endinterface
module subs(bus.s p);
  logic x;
  assign x = p.d[0];
endmodule
module top(input logic clk);
  bus i(.clk(clk));
  subs u(.p(i));
endmodule
