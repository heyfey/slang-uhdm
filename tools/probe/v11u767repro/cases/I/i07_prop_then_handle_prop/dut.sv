package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_predecessors;
    protected edges_t m_successors;
    protected ph m_end;
    extern local function int get_pred();
  endclass
  function int ph::get_pred();
    foreach (m_predecessors[pred]) get_pred++;
    foreach (m_end.m_successors[pred]) get_pred--;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
