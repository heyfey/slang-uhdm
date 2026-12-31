module sub;
  parameter W = 8;
  parameter Z = 0;
  parameter A = (!Z) ? 7 : W;
  parameter B1 = A;
  localparam B2 = A;
endmodule
module top;
  sub u();
  sub #(.Z(1)) v();
endmodule
