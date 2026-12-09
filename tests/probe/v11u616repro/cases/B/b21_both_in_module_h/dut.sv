module top;
class D;
  int k;
endclass
class C;
  typedef D T;
endclass
  class U;
    C::T x;
  endclass
endmodule
