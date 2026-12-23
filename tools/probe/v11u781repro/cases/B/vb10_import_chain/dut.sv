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
package ap;
  import up::*;
  int k;
endpackage
package cp;
  import ap::*;
  import up::*;
  int j;
endpackage
module top;
  up::hop h;
  up::ph p;
  initial begin
    h = new;
    p = new;
    h.fin(p);
    $display(ap::k, cp::j);
  end
endmodule
