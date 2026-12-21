package up;
  class ph;
    typedef bit edges_t[ph];
    typedef int names_t[string];
    protected edges_t m_pred;
    protected names_t m_names;
    int n;
    extern function void add(ph w);
  endclass
  function void ph::add(ph w);
    foreach (w.m_pred[p]) begin
      p.m_pred[this] = 1;
    end
    foreach (w.m_names[p]) begin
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
  initial begin
    o = new;
    o.add(o);
    $display(ap::k);
  end
endmodule
