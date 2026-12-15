package q;
  class qq #(type T = int); T v[$]; function T get(int i); return v[i]; endfunction
    function T get2(int i, int j); return v[i+j]; endfunction endclass
  class c;
    extern function int f();
  endclass
  function int c::f();
    qq#(int) rq;
    int r;
    int a[3];
    foreach (a[i]) begin
      r = rq.get(i);
    end
    return r;
  endfunction
endpackage
package r;
  import q::*;
  class d extends c; endclass
endpackage
module top; endmodule
