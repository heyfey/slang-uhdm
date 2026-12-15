package p;
  class c;
    typedef int q_t[$];
    extern function q_t f();
  endclass
  function c::q_t c::f();
    q_t loc;
    loc.push_back(1);
    return loc;
  endfunction
endpackage
module top; endmodule
