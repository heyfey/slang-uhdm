package p;
  class ph;
    typedef int q_t[$];
    extern function void f();
  endclass
  function void ph::f();
    q_t loc;
    loc.delete();
  endfunction
endpackage
module top; import p::*; ph h; endmodule
