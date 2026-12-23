package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_succ;
    protected edges_t m_vis;
    extern function int walk();
  endclass
  function int ph::walk();
    int n = 0;
    foreach (m_succ[succ]) begin
      if (!m_vis.exists(succ)) n++;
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
    $display(o.walk(), ap::k);
  end
endmodule
