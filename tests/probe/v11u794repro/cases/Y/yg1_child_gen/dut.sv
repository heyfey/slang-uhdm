interface bif(input logic clk);
  logic d;
endinterface
interface mid(input logic clk);
  bif b0(clk);
endinterface
module top(input logic clk);
  if (1) begin : g
    mid gm(clk);
  end
endmodule
