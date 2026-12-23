package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_succ;
    extern function int walk(ph t);
  endclass
  function int ph::walk(ph t);
    edges_t visited;
    int n = 0;
    if (!visited.exists(t)) n++;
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
    $display(o.walk(o), ap::k);
  end
endmodule
