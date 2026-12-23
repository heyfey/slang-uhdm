package p;
  class c;
    typedef int q_t[$];
    q_t mem;
    extern function void f();
  endclass
  function void c::f();
    q_t loc;
    loc = mem;
  endfunction
endpackage
module top; endmodule
