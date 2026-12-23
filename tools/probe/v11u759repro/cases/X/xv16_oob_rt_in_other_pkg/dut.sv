package pa;
  class rt;
    typedef int q_t[$];
  endclass
endpackage
package pk;
  class c;
    extern function int f();
  endclass
  function int c::f();
    pa::rt::q_t all[string];
    return all.size();
  endfunction
endpackage
module top;
  pk::c h; initial h = new;
endmodule
