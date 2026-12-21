package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_predecessors;
    protected edges_t m_successors;
    protected ph m_end;
    extern local function void get_pred(output edges_t pred_of_succ);
  endclass
  function void ph::get_pred(output edges_t pred_of_succ);
    foreach (pred_of_succ[pred]) pred_of_succ.delete(pred);
    foreach (m_predecessors[pred]) pred_of_succ[pred] = 1;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
