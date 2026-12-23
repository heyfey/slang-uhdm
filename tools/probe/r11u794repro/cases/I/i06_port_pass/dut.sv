interface bif;
  logic clk;
endinterface
interface pif(bif bus);
endinterface
interface hold;
  bif BUS();
  pif P(.bus(BUS));
endinterface
module top;
  hold h();
endmodule
