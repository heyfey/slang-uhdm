interface bif;
  logic clk;
endinterface
interface pif(bif bus);
endinterface
interface hold;
  assign z = 1'b0;
  bif BUS();
  pif P(.bus(BUS));
endinterface
module top;
  hold h();
endmodule
