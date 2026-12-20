package p;
  class ph;
    typedef bit edges_t[int];
    edges_t m_pred;
    extern function void add(ph w);
  endclass
  function void ph::add(ph w);
    foreach (w.m_pred[k]) begin
      m_pred[k] = 1;
    end
  endfunction
endpackage
module top; endmodule
