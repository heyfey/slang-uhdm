package up;
  class ph;
    typedef bit edges_t[ph];
    typedef bit iset_t[int];
    protected edges_t m_succ;
    extern function int walk(ph from, int fi);
  endclass
  function int ph::walk(ph from, int fi);
    edges_t visited;
    iset_t iv;
    ph succ;
    int n = 0;
    foreach (from.m_succ[succ]) if (succ != null) n++;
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
