package up;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_succ;
  endclass
  class hop;
    ph q[$];
    extern function new(ph p);
  endclass
  function hop::new(ph p);
    ph::edges_t edges;
    edges = p.m_succ;
    if (edges.size() != 0) begin
      ph succ;
      foreach (edges[succ]) begin
        q.push_back(succ);
      end
    end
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
    p = new;
    h = new(p);
    $display(ap::k);
  end
endmodule
