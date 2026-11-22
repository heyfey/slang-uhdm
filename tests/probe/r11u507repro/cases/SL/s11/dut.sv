package p;
  class c;
    extern function int f;
  endclass
  function int c::f;
    int k = 2;
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
