package p;
class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y;
  extern function new();
endclass
function D::new();
  x = 1;
  y = 2;
endfunction
endpackage
module top;
  import p::*;
  D o;
  initial o = new;
endmodule
