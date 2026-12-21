package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_successors;
    protected ph m_end_node;
    function int add();
      foreach (m_end_node.m_successors[succ]) add++;
    endfunction
  endclass
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
