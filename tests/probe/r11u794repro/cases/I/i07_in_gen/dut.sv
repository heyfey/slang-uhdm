interface bif;
  logic clk;
endinterface
interface hold;
  bif BUS();
endinterface
module top;
  if (1) begin : g
    hold h();
  end
endmodule
