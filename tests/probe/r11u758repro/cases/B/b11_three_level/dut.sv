package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[p]) begin
      foreach (p.m_pred[q]) begin
        foreach (q.m_pred[r]) x[r] = 1;
      end
    end
  endfunction
endpackage
module top;
endmodule
