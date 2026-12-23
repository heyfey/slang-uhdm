package up;
  class cache;
    typedef int unsigned size_t;
    typedef bit [7:0] key_t;
    size_t m;
    extern function void put(key_t k, size_t n);
  endclass
  function void cache::put(cache::key_t k, cache::size_t n);
    m = n + k;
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
    o.put(1, 2);
    $display(ap::k);
  end
endmodule
