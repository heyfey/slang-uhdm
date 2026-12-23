package up;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_succ;
    int x;
    function int get();
      return x;
    endfunction
  endclass
  class hop;
    extern task fin(ph p);
  endclass
  task hop::fin(ph p);
    ph::edges_t edges;
    ph q[$];
    int s;
    edges = p.m_succ;
    if (edges.size() != 0) begin
      ph succ;
      foreach (edges[succ]) begin
        if (succ != null)
          s = s + succ.x + succ.get();
        edges[succ] = 0;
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
  up::ph p;
  initial begin
    h = new;
    p = new;
    h.fin(p);
    $display(ap::k);
  end
endmodule
