package q;
  class qq; int v[$]; function int get(int i); return v[i]; endfunction endclass
  class c;
    function int f();
      qq rq;
      int r;
      int i;
      r = rq.get(i);
      return r;
    endfunction
  endclass
endpackage
package r;
  import q::*;
endpackage
module top; endmodule
