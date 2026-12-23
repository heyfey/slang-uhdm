package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_succ;
    extern function int walk();
  endclass
  function int ph::walk();
    edges_t visited;
    ph t;
    int n = 0;
    t = this;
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
    $display(o.walk(), ap::k);
  end
endmodule
