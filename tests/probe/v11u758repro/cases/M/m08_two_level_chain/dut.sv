package pk;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    edges_t m_succ;
    int n;
    extern function void f();
  endclass
  function void ph::f();
    edges_t pred;
    foreach (pred[a]) begin
      foreach (a.m_pred[b]) begin
        foreach (b.m_succ[c]) n++;
      end
    end
  endfunction
endpackage
module top;
endmodule
