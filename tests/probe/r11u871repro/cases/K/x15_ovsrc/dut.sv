module sub;
  parameter A = 3;
  parameter B1 = A;
  parameter B2 = 4;
endmodule
module top;
  sub #(.A(8'h12)) u();
  sub #(.A(5), .B1(9)) v();
endmodule
