package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_predecessors;
    protected edges_t m_successors;
    protected ph m_end_node;
    extern function void add(ph end_node);
  endclass
  function void ph::add(ph end_node);
    foreach (m_end_node.m_successors[succ]) begin
      succ.m_predecessors[end_node] = 1;
    end
  endfunction
endpackage
package q;
  int k;
endpackage
import q::*;
module top;
  p::ph h;
  initial h = new;
endmodule
