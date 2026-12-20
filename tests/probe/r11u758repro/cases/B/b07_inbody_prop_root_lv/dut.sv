package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    task f();
      foreach (m_pred[p]) begin
        foreach (p.m_pred[q]) m_pred[q] = 1;
      end
    endtask
  endclass
endpackage
module top;
endmodule
