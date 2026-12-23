package up;
  class cache;
    typedef int unsigned size_t;
    size_t m;
    extern function void set_all(size_t vals[2]);
  endclass
  function void cache::set_all(cache::size_t vals[2]);
    m = vals[0];
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::cache o;
  int unsigned a[2];
  initial begin
    o = new;
    o.set_all(a);
    $display(ap::k);
  end
endmodule
