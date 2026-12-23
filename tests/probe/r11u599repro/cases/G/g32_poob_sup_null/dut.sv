package p;
class B;
  int r;
  function new(string n = "", B p = null); r = 1; endfunction
endclass
class D extends B;
  int x, y;
  extern function new();
endclass
function D::new();
  super.new("top", null);
  x = 1;
endfunction
endpackage
module top;
  import p::*;
  D o;
  initial o = new;
endmodule
