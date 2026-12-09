class C;
  typedef int T;
endclass
class U;
  C::T x;
endclass
module top;
  U u = new;
  initial u.x = 1;
endmodule
