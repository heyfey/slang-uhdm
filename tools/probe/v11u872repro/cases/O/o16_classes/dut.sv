package p;
  class A;
  endclass
`include "cb.vh"
  class C;
  endclass
endpackage
module top;
  import p::*;
  A a; B b; C c;
endmodule
