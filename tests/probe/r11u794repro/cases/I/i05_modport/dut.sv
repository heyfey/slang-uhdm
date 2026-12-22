interface bif;
  logic clk;
  modport mp(input clk);
endinterface
interface hold;
  bif BUS();
endinterface
module top;
  hold h();
endmodule
