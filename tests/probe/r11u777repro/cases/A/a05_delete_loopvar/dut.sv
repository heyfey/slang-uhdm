package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_succ;
    extern function void walk();
  endclass
  function void ph::walk();
    edges_t visited;
    foreach (m_succ[succ]) begin
      visited.delete(succ);
    end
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
    o.walk();
    $display(ap::k);
  end
endmodule
