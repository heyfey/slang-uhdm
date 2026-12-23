package p;
  class ph;
    typedef int q_t[$];
  endclass
endpackage
module top;
  function automatic int f();
    p::ph::q_t loc;
    return loc.size();
  endfunction
endmodule
