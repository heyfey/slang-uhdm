package up;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_succ;
  endclass
  class hop;
    extern function int cnt(ph p);
  endclass
  function int hop::cnt(ph p);
    ph::edges_t edges;
    ph q[$];
    edges = p.m_succ;
    if (edges.size() != 0) begin
      ph succ;
      foreach (edges[succ]) begin
        q.push_back(succ);
      end
    end
    return q.size();
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::hop h;
  up::ph p;
  initial begin
    h = new;
    p = new;
    $display(h.cnt(p), ap::k);
  end
endmodule
