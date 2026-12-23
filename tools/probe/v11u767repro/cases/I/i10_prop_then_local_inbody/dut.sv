package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_predecessors;
    protected edges_t m_successors;
    protected ph m_end;
    local function void get_pred(output edges_t pred_of_succ);
      foreach (m_predecessors[pred]) pred_of_succ[pred] = 1;
      foreach (pred_of_succ[pred]) pred_of_succ.delete(pred);
    endfunction
  endclass
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
