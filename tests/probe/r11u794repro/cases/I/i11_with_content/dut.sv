interface bif;
  logic clk;
endinterface
interface hold;
  logic [3:0] d;
  bif BUS();
  assign d = 4'h3;
  modport mp(input d);
endinterface
module top;
  hold h();
endmodule
