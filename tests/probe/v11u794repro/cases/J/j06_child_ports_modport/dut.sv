interface bif(input logic clk);
  logic d;
  modport m(input d);
endinterface
interface hold(input logic clk);
  bif b0(clk);
  bif b1(.clk(clk));
endinterface
module top(input logic clk);
  hold h(clk);
  hold ha[1:0](clk);
endmodule
