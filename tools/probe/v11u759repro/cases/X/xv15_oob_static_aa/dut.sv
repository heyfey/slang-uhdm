package pk;
  class rt;
    typedef int q_t[$];
  endclass
  class c;
    extern static function int f();
  endclass
  function int c::f();
    rt::q_t all[string];
    return all.size();
  endfunction
endpackage
module top;
  pk::c h; initial h = new;
endmodule
