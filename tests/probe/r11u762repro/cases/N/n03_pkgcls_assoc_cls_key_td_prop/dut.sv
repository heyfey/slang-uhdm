package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_predecessors;
    protected edges_t m_successors;
    protected ph m_end_node;
  endclass
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
