package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_succ;
    extern function int walk();
  endclass
  function int ph::walk();
    edges_t visited;
    ph node;
    int n = 0;
    node = this;
    foreach (node.m_succ[succ]) begin
      if (!visited.exists(succ)) begin
        visited[succ] = 1;
        n++;
      end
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
