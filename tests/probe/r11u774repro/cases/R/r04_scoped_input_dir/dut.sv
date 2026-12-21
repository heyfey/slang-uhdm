package up;
  class cache;
    typedef int unsigned size_t;
    size_t m;
    extern function void set_max(input size_t max_size = 256);
  endclass
  function void cache::set_max(input cache::size_t max_size = 256);
    m = max_size;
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
    o.set_max(3);
    $display(ap::k);
  end
endmodule
