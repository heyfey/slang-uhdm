package pk;
  class rt;
    typedef int q_t[$];
  endclass
  class c;
    extern function int f();
  endclass
  function int c::f();
    rt::q_t all[2][3];
    return 0;
  endfunction
endpackage
module top;
  pk::c h; initial h = new;
endmodule
