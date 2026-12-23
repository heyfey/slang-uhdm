package q;
  class qq; int v[$]; function int get(int i); return v[i]; endfunction endclass
  class c;
    function int f();
      qq rq;
      int r;
      for (int i = 0; i < 2; i++) begin
        r = rq.get(i);
      end
      return r;
    endfunction
  endclass
endpackage
package r;
  import q::*;
endpackage
module top; endmodule
