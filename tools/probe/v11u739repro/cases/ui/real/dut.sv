package p;
  parameter real A = 2.0;
endpackage
import p::*;
class k1;
  real x;
  function void f();
    x = A;
  endfunction
endclass
module top;
endmodule
