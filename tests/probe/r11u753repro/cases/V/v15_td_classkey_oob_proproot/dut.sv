package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    ph m_end;
    extern function void add();
  endclass
  function void ph::add();
    foreach (m_end.m_pred[succ]) begin
      succ.m_pred[this] = 1;
    end
  endfunction
endpackage
module top; endmodule
