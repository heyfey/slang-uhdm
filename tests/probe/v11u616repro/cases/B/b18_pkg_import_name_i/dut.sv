package P;
class C;
  typedef int T;
endclass
endpackage
package Q;
import P::C;
class U;
  C::T x;
endclass
endpackage
module top;
endmodule
