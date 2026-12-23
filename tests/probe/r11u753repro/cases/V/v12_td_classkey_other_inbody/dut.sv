package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
  endclass
  class other;
    function void scan(ph w);
      foreach (w.m_pred[pred]) begin
        pred.m_pred[w] = 1;
      end
    endfunction
  endclass
endpackage
module top; endmodule
