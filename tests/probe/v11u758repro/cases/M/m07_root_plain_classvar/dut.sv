package pk;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    int n;
    extern function void f(ph o);
  endclass
  function void ph::f(ph o);
    foreach (o.m_pred[q]) n++;
  endfunction
endpackage
module top;
endmodule
