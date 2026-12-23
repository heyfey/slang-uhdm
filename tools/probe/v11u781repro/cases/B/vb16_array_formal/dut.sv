package up;
  class ph;
    typedef bit edges_t[ph];
  endclass
  class hop;
    extern task fin(ph::edges_t edges);
  endclass
  task hop::fin(ph::edges_t edges);
    ph q[$];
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
module top;
  up::hop h;
  up::ph::edges_t e;
  initial begin
    h = new;
    h.fin(e);
    $display(ap::k);
  end
endmodule
