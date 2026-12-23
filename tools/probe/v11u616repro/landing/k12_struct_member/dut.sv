class C;
  typedef logic [7:0] T;
endclass
class U;
  struct { C::T a; int b; } s;
endclass
module top;
endmodule
