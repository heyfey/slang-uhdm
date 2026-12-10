program prg;
  enum logic [1:0] {PM0, PM1} [1:0] pv;
  initial pv = '0;
endprogram
module top;
  prg u();
endmodule
