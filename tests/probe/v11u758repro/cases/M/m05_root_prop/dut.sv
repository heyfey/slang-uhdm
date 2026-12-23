package pk;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    int n;
    extern function void f();
  endclass
  function void ph::f();
    foreach (m_pred[p]) foreach (p.m_pred[q]) n++;
  endfunction
endpackage
module top;
endmodule
