package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_succ;
    extern function int walk();
  endclass
  function int ph::walk();
    edges_t visited;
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
package bp;
  import up::*;
  int j;
endpackage
module top;
  up::ph o;
  initial begin
    o = new;
    $display(o.walk(), ap::k, bp::j);
  end
endmodule
