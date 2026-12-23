class C #(type E = int);
  typedef E T;
endclass
class U;
  C#(byte)::T x;
endclass
module top;
endmodule
