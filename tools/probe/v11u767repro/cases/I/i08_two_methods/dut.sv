package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_predecessors;
    protected edges_t m_successors;
    protected ph m_end;
    extern local function int get_pred();
    extern local function void put_pred(output edges_t pred_of_succ);
  endclass
  function int ph::get_pred();
    foreach (m_predecessors[pred]) get_pred++;
  endfunction
  function void ph::put_pred(output edges_t pred_of_succ);
    foreach (pred_of_succ[pred]) pred_of_succ.delete(pred);
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
