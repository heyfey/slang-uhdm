class C;
  typedef logic [7:0] T;
endclass
class U;
  C::T x;
endclass
module top;
  C::T v;
endmodule
