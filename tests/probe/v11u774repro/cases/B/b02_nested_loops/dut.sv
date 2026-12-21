package up;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_pred;
    extern function void add(ph w);
  endclass
  function void ph::add(ph w);
    foreach (w.m_pred[p]) begin
      foreach (p.m_pred[q]) begin
        q.m_pred[this] = 1;
      end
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
    o.add(o);
    $display(ap::k);
  end
endmodule
