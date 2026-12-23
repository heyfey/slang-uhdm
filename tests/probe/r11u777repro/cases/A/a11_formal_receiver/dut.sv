package up;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_succ;
    extern function int walk(edges_t visited);
  endclass
  function int ph::walk(edges_t visited);
    int n = 0;
    foreach (m_succ[succ]) begin
      if (!visited.exists(succ)) n++;
    end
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
    $display(o.walk(o.m_succ), ap::k);
  end
endmodule
