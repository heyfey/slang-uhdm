package p;
  class ph;
    typedef bit edges_t[ph];
    edges_t m_pred;
    extern function void add();
  endclass
  function void ph::add();
    edges_t predecessors;
    foreach (m_pred[p]) begin
      predecessors[p] = 1;
    end
    foreach (predecessors[p]) begin
      predecessors.delete(p);
    end
  endfunction
endpackage
module top; endmodule
