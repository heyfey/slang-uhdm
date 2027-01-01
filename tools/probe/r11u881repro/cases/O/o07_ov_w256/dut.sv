module top;
  sub #(.P(0)) d1();
  sub #(.P(1)) d2();
  sub #(.P(4294967295)) d3();
  sub #(.P(4294967296)) d4();
  sub #(.P('1)) d6();
  sub #(.P(256'h0)) d7();
  sub #(.P(256'h12)) d8();
endmodule

module sub #(parameter logic [255:0] P) ();
endmodule
