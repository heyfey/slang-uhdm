package pk;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    int n;
    function void f();
      edges_t pred;
      foreach (pred[p]) foreach (p.m_pred[q]) n++;
    endfunction
  endclass
endpackage
module top;
endmodule
