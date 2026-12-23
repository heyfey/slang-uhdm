package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_pred;
    function void f();
      foreach (m_pred[pred]) pred.f();
    endfunction
  endclass
endpackage
module top; endmodule
