package p;
  class ph;
    typedef bit edges_t[string];
    edges_t m_pred;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    foreach (x[k]) m_pred[k] = 1;
    foreach (m_pred[k]) x[k] = 0;
  endfunction
endpackage
module top;
endmodule
