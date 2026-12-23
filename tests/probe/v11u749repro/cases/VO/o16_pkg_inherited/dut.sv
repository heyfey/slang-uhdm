package p;
  interface class i1;
    typedef int T;
  endclass
  interface class i2 extends i1;
  endclass
  class C;
    function void f(i2::T a);
    endfunction
  endclass
endpackage
module top ();
  import p::*;
endmodule
