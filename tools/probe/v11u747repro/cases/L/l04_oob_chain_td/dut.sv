package p;
  class c;
    typedef int q_t[$];
    typedef q_t r_t;
    extern function void f();
  endclass
  function void c::f();
    r_t loc;
    loc.push_back(1);
  endfunction
endpackage
module top; endmodule
