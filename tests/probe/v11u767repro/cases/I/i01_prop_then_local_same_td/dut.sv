package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_predecessors;
    protected edges_t m_successors;
    protected ph m_end;
    extern local function void get_pred();
  endclass
  function void ph::get_pred();
    edges_t loc;
    foreach (m_predecessors[pred]) loc[pred] = 1;
    foreach (loc[pred]) loc.delete(pred);
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
