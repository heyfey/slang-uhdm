package q;
  class qq #(type T = int); T v[$]; function T get(int i); return v[i]; endfunction endclass
  class c;
    extern function int f();
  endclass
  function int c::f();
    qq#(int) rq;
    int r;
    int i;
    r = rq.get(i);
    return r;
  endfunction
endpackage
package r;
  import q::*;
  class d extends c; endclass
endpackage
module top; endmodule
