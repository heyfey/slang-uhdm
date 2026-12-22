package up;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_succ;
  endclass
  class hop #(int W = 1);
    extern task fin(ph p);
  endclass
  task hop::fin(ph p);
    ph::edges_t edges;
    ph q[$];
    edges = p.m_succ;
    if (edges.size() != W) begin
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
module top;
  up::hop #(1) h1;
  up::hop #(2) h2;
  up::ph p;
  initial begin
    h1 = new;
    h2 = new;
    p = new;
    h1.fin(p);
    h2.fin(p);
    $display(ap::k);
  end
endmodule
