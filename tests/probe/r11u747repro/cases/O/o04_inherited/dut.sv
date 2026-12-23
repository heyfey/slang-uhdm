package p;
  class b;
    typedef int q_t[$];
  endclass
  class ph extends b;
    extern function void f();
  endclass
  function void ph::f();
    q_t loc;
    loc.delete();
  endfunction
endpackage
module top; endmodule
