interface bif;
  logic clk;
endinterface
interface hold;
  bif BUS();
endinterface
module top;
  hold h[1:0]();
endmodule
