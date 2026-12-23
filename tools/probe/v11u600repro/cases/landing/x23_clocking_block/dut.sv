interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  clocking cb @(posedge clk);
    input d;
  endclocking
  modport m(input clk, output d);
  modport s(input clk, clocking cb);
endinterface
module subm(bus.m p);
  assign p.d = '0;
endmodule
module top(input logic clk);
  bus i(.clk(clk));
  subm u(.p(i));
endmodule
