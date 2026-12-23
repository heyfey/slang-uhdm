package p;
  typedef class ph;
  class b;
    protected ph m_up;
  endclass
  class ph extends b;
    typedef bit map_t[int];
    protected map_t m_map;
    protected ph m_end_node;
    extern function int add();
  endclass
  function int ph::add();
    foreach (m_up.m_map[x]) add++;
  endfunction
endpackage
import p::*;
module top;
  p::ph h;
  initial h = new;
endmodule
