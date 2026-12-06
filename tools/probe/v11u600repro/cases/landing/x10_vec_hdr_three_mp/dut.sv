interface bus #(parameter int W = 4)(input logic [1:0] clk);
  logic [W-1:0] d;
  modport a(input clk, output d);
  modport b(input clk, input d);
  modport c(input clk);
endinterface
module suba(bus.a p);
  assign p.d = '0;
endmodule
module top(input logic [1:0] clk);
  bus #(.W(6)) i1(.clk(clk));
  bus #(.W(8)) i2(.clk(clk));
  suba u1(.p(i1));
  suba u2(.p(i2));
endmodule
