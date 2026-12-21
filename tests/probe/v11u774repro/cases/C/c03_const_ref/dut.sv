package up;
  class cache;
    typedef int unsigned size_t;
    size_t m;
    extern function void take(const ref size_t max_size);
  endclass
  function void cache::take(const ref cache::size_t max_size);
    m = max_size;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::cache o;
  int unsigned v;
  initial begin
    o = new;
    o.take(v);
    $display(ap::k);
  end
endmodule
