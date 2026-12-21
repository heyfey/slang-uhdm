package up;
  class cache;
    typedef cache this_t;
    int m;
    extern function void take(this_t c);
  endclass
  function void cache::take(cache::this_t c);
    if (c != null) m = 1;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::cache o;
  initial begin
    o = new;
    o.take(o);
    $display(ap::k);
  end
endmodule
