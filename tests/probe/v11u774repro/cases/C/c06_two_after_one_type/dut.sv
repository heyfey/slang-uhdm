package up;
  class cache;
    typedef int unsigned size_t;
    size_t m;
    extern function void set2(size_t lo, hi);
  endclass
  function void cache::set2(cache::size_t lo, hi);
    m = lo + hi;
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
    o.set2(1, 2);
    $display(ap::k);
  end
endmodule
