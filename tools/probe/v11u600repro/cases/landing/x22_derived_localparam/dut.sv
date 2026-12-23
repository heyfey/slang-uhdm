interface bus #(parameter int W = 4)(input logic clk);
  localparam int H = W / 2;
  logic [W-1:0] d;
  logic [H-1:0] hd;
  modport m(input clk, output d, hd);
  modport s(input clk, input d, hd);
endinterface
module subm(bus.m p);
  assign p.d = '0;
endmodule
module top(input logic clk);
  bus #(.W(6)) i1(.clk(clk));
  bus #(.W(8)) i2(.clk(clk));
  subm u1(.p(i1));
  subm u2(.p(i2));
endmodule
