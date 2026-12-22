package up;
  class ph;
    typedef bit edges_t[ph];
    typedef bit iset_t[int];
    protected edges_t m_succ;
    extern static function int sx(edges_t rs, ph z);
    extern function int walk(ph from, int fi);
  endclass
  function int ph::walk(ph from, int fi);
    edges_t visited;
    iset_t iv;
    int n = 0;
    n += sx(m_succ, from);
    return n;
  endfunction
  function int ph::sx(edges_t rs, ph z);
    return rs.exists(z);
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
