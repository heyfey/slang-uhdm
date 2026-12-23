package p;
  class ph;
    typedef bit m_t[ph];
    extern function int f();
  endclass
  function int ph::f();
    m_t loc;
    return loc.num();
  endfunction
endpackage
module top; endmodule
