package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_predecessors;
    extern local function void get_pred(output edges_t pred_of_succ);
  endclass
  function void ph::get_pred(output edges_t pred_of_succ);
    ph successors[];
    foreach (successors[s]) begin
      foreach (successors[s].m_predecessors[pred]) begin
        pred_of_succ[pred] = 1;
      end
    end
    foreach (pred_of_succ[pred]) begin
      pred_of_succ.delete(pred);
    end
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
