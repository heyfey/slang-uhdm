interface bif;
  logic clk;
endinterface
interface hold;
  bif BUS[1:0]();
endinterface
module top;
  hold h();
endmodule
