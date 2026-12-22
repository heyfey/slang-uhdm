interface bif(input logic clk);
  logic d;
endinterface
interface hold(input logic clk);
  bif b0(clk);
endinterface
module top(input logic clk);
  for (genvar i = 0; i < 2; i++) begin : g
    hold h(clk);
  end
endmodule
