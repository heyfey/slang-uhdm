package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_predecessors;
    protected edges_t m_successors;
    protected ph m_end;
    extern local function void get_pred(output edges_t a, input edges_t b);
  endclass
  function void ph::get_pred(output edges_t a, input edges_t b);
    foreach (b[pred]) a[pred] = 1;
    foreach (a[pred]) a.delete(pred);
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
