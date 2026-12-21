package up;
  class cache;
    typedef int unsigned size_t;
    size_t m;
    extern function void get_max(output size_t max_size);
  endclass
  function void cache::get_max(output cache::size_t max_size);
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
    o.get_max(v);
    $display(ap::k);
  end
endmodule
