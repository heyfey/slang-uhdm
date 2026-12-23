package up;
  class ph;
    typedef bit edges_t[ph];
    typedef bit iset_t[int];
    protected edges_t m_succ;
    function int h(output ph k);
      k = null;
      return 1;
    endfunction
    extern function int walk(ph from, int fi);
  endclass
  function int ph::walk(ph from, int fi);
    edges_t visited;
    iset_t iv;
    ph node;
    ph key;
    int n = 0;
    n += node.h(key);
    return n;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph o;
  initial begin
    o = new;
    $display(o.walk(o, 1), ap::k);
  end
endmodule
