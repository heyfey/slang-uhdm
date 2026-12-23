package p;
  class ph;
    typedef int q_t[$];
    extern function int f();
  endclass
  function int ph::f();
    q_t loc = {1, 2};
    return loc.size();
  endfunction
endpackage
module top; endmodule
