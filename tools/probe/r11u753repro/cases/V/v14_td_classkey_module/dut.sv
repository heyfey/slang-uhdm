package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
  endclass
endpackage
module top;
  import p::*;
  function automatic void scan(ph w);
    foreach (w.m_pred[pred]) begin
      pred.m_pred[w] = 1;
    end
  endfunction
endmodule
