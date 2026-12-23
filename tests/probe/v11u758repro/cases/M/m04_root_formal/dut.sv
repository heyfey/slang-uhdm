package pk;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    int n;
    extern function void f(edges_t pred);
  endclass
  function void ph::f(edges_t pred);
    foreach (pred[p]) foreach (p.m_pred[q]) n++;
  endfunction
endpackage
module top;
endmodule
