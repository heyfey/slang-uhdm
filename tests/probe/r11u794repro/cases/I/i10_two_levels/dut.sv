interface bif;
  logic clk;
endinterface
interface mid;
  bif BUS();
endinterface
interface hold;
  mid M();
endinterface
module top;
  hold h();
endmodule
