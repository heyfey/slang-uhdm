interface bif;
  logic clk;
endinterface
interface pif(bif bus);
endinterface
interface hold;
  bif BUS();
  pif P(.bus(BUS));
  assign z = 1'b0;
endinterface
module top;
  hold h();
endmodule
