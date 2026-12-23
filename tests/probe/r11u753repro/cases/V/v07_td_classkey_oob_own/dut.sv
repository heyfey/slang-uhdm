package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    extern function void add();
  endclass
  function void ph::add();
    foreach (m_pred[pred]) begin
      pred.m_pred[this] = 1;
    end
  endfunction
endpackage
module top; endmodule
