package p;
  class ph;
    typedef bit map_t[int];
    protected map_t m_map;
    protected ph m_end_node;
    extern function int add();
  endclass
  function int ph::add();
    foreach (m_end_node.m_end_node.m_map[x]) add++;
  endfunction
endpackage
import p::*;
module top;
  p::ph h;
  initial h = new;
endmodule
