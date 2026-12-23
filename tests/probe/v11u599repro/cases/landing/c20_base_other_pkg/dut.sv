package q;
  class B;
    int r;
    function new(int a = 0); r = a; endfunction
  endclass
endpackage
package p;
  class D extends q::B;
    int x, y;
    function new();
      super.new(5);
      y = 2;
    endfunction
  endclass
endpackage
module top;
  import p::*;
  D o;
  initial o = new;
endmodule
