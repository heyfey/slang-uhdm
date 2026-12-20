package pk;
  class rt;
    typedef bit [3:0] b_t;
  endclass
  class c;
    extern function int f();
  endclass
  function int c::f();
    rt::b_t all[string];
    return all.size();
  endfunction
endpackage
module top;
  pk::c h; initial h = new;
endmodule
