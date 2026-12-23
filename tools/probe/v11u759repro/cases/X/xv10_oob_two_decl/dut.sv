package pk;
  class rt;
    typedef int q_t[$];
  endclass
  class c;
    extern function int f();
  endclass
  function int c::f();
    rt::q_t a1[string], a2[string];
    return a1.size() + a2.size();
  endfunction
endpackage
module top;
  pk::c h; initial h = new;
endmodule
