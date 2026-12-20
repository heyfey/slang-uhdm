package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    extern function void f();
  endclass
  function void ph::f();
    ph p;
    foreach (p.m_pred[q]) m_pred[q] = 1;
  endfunction
endpackage
module top;
endmodule
