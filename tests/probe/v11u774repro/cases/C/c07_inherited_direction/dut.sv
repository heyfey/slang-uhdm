package up;
  class cache;
    typedef int unsigned size_t;
    size_t m;
    extern function void set2(input size_t lo, size_t hi);
  endclass
  function void cache::set2(input cache::size_t lo, cache::size_t hi);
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
