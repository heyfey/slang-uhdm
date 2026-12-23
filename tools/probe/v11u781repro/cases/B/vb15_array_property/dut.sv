package up;
  class ph;
    typedef bit edges_t[ph];
  endclass
  class hop;
    ph::edges_t m_edges;
    extern task fin();
  endclass
  task hop::fin();
    ph q[$];
    if (m_edges.size() != 0) begin
      ph succ;
      foreach (m_edges[succ]) begin
        q.push_back(succ);
      end
    end
  endtask
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::hop h;
  initial begin
    h = new;
    h.fin();
    $display(ap::k);
  end
endmodule
