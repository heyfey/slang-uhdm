interface bif(input logic clk);
  logic d;
endinterface
interface hold;
  if (1) begin : g
    bif b(xc);
  end
endinterface
module top;
  hold h();
endmodule
