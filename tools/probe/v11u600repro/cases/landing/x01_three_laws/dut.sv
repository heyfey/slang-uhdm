interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d);
  modport s(input clk, input d);
endinterface
module subg(interface.m p);
  assign p.d = '0;
endmodule
module subs(bus.s p);
  logic x;
  assign x = p.d[0];
endmodule
module top(input logic clk);
  bus #(.W(6)) i1(.clk(clk));
  bus #(.W(8)) i2(.clk(clk));
  subg u1(.p(i1));
  subs u2(.p(i2));
endmodule
