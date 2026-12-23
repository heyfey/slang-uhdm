package p;
  class k; endclass
  typedef logic [3:0] td_t;
  class c;
    extern function int f();
  endclass
  function int c::f();
    static int a1[string][$];
    static k c1[string][$];
    return 0;
  endfunction
endpackage
module top; endmodule
