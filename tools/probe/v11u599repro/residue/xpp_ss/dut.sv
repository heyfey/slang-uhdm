package P;
class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y, z;
  extern function new();
endclass
function D::new();
    x = 1;
    y = 2;
endfunction
endpackage
import P::*;
module top;
  D o;
  initial o = new;
endmodule
