module top;
  localparam Q = 72'h5;
  localparam R = 7;
  sub #(.P(0)) u0();
  sub #(.P(5)) u1();
  sub #(.P(72'h5)) u2();
  sub #(.P(72'b101)) u3();
  sub #(.P('h5)) u4();
  sub #(.P(72'd5)) u5();
  sub #(.P(Q)) u6();
  sub #(.P(R)) u7();
  sub #(.P(8'hA5)) u8();
  sub #(.P(3 + 4)) u9();
endmodule

module sub;
  parameter [71:0] P = 72'h0;
endmodule
