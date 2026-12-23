package up;
  class node;
    int v;
  endclass
  class cache;
    typedef node node_t;
    int m;
    extern function void upd(node_t n);
  endclass
  function void cache::upd(cache::node_t n);
    if (n != null) m = 1;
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
    o.upd(null);
    $display(ap::k);
  end
endmodule
