package p;
  parameter int A = 5;
endpackage
import p::*;
module m;
endmodule
module top;
  m u1();
  m u2();
endmodule
