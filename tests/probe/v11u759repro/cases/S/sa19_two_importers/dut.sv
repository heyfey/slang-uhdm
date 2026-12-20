package pk;
  bit a;
  int b;
endpackage
module m1;
  import pk::*;
  initial a = 1;
endmodule
module m2;
  import pk::*;
  initial b = 2;
endmodule
module top;
  m1 u1(); m2 u2();
endmodule
