class C;
  typedef enum bit [1:0] {A0, B0} T;
endclass
class U;
  C::T x = C::B0;
endclass
module top;
endmodule
