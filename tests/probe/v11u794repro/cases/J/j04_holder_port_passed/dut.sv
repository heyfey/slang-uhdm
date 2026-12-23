interface bif;
  logic clk;
endinterface
interface hold;
  bif b();
  logic v;
endinterface
module user(hold hp);
  logic t;
  assign t = hp.v;
endmodule
module top;
  hold h();
  user u(.hp(h));
endmodule
