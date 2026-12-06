package p;
class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y;
  function new();
    super.new(2);
    x = 1;
  endfunction
endclass
endpackage
module top;
  import p::*;
  D o;
  initial o = new;
endmodule
