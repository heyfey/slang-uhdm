package up;
  class node #(type K = int);
    K v;
  endclass
  class cache #(type K = int);
    typedef node#(K) node_t;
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
  up::cache#(int) o;
  initial begin
    o = new;
    o.upd(null);
    $display(ap::k);
  end
endmodule
