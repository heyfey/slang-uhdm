package up;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_succ;
  endclass
  class hop;
    extern task fin(ph p);
  endclass
  task hop::fin(ph p);
    ph::edges_t edges;
    ph q[$];
    edges = p.m_succ;
    if (edges.size() != 0) begin
      ph succ;
      foreach (edges[succ]) begin
        q.push_back(succ);
      end
    end
  endtask
endpackage
import up::*;
package ap;
  int k;
endpackage
module top;
  hop h;
  ph p;
  initial begin
    h = new;
    p = new;
    h.fin(p);
    $display(ap::k);
  end
endmodule
