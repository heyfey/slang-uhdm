package up;
  class cache;
    typedef int unsigned size_t;
    size_t m;
    extern function void bump(ref size_t max_size);
  endclass
  function void cache::bump(ref cache::size_t max_size);
    max_size = m;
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
    o.bump(v);
    $display(ap::k);
  end
endmodule
