package pk;
  class ph;
    typedef bit edges_t[ph];
    int m_q[$];
    int n;
    extern function void f();
  endclass
  function void ph::f();
    edges_t pred;
    foreach (pred[p]) foreach (p.m_q[k]) n += p.m_q[k];
  endfunction
endpackage
module top;
endmodule
