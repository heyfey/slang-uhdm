interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d), s(input clk, input d);
endinterface
module subm(bus.m p);
  assign p.d = '0;
endmodule
module top(input logic clk);
  bus i(.clk(clk));
  subm u(.p(i));
endmodule
