package p;
  class c;
    extern function int f();
  endclass
  function int c::f();
    static int a[string][$];
    int k;
    foreach (a[s, j]) k++;
    return k;
  endfunction
endpackage
module top;
  import p::*;
endmodule
