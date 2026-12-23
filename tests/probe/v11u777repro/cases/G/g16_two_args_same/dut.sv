package up;
  class ph;
    typedef bit edges_t[ph];
    typedef bit iset_t[int];
    protected edges_t m_succ;
    function int f2(int a, int b);
      return a + b;
    endfunction
    extern function int walk(ph from, int fi);
  endclass
  function int ph::walk(ph from, int fi);
    edges_t visited;
    iset_t iv;
    int ik;
    ph node;
    int n = 0;
    n += node.f2(ik, ik);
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
