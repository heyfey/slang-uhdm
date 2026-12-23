package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    extern function void add(ph w);
  endclass
  class other;
    extern function void scan(ph w);
  endclass
  function void other::scan(ph w);
    foreach (w.m_pred[pred]) begin
      pred.m_pred[w] = 1;
    end
  endfunction
  function void ph::add(ph w);
  endfunction
endpackage
module top; endmodule
