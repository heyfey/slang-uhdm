interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d);
  modport s(input clk, input d);
endinterface
module subr(bus.s p, output logic q);
  always @(posedge p.clk) q <= p.d[0];
endmodule
module top(input logic clk);
  logic q;
  bus i(.clk(clk));
  subr u(.p(i), .q(q));
endmodule
