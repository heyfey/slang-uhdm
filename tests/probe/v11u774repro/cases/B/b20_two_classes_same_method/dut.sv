package up;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    extern function void add(ph w);
  endclass
  class qh;
    typedef int by_s_t[string];
    by_s_t m_pred;
    int n;
    extern function void add(qh w);
  endclass
  function void ph::add(ph w);
    foreach (w.m_pred[p]) begin
      p.m_pred[this] = 1;
    end
  endfunction
  function void qh::add(qh w);
    foreach (w.m_pred[p]) begin
      n += p.len();
    end
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph o;
  up::qh q;
  initial begin
    o = new;
    q = new;
    o.add(o);
    q.add(q);
    $display(ap::k);
  end
endmodule
