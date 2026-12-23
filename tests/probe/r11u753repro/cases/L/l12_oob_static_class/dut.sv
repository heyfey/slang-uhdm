package p;
  class k; endclass
  class c;
    extern function int f();
  endclass
  function int c::f();
    static k a[string][$];
    return 0;
  endfunction
endpackage
module top; endmodule
