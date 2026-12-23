package p;
  class q;
    typedef bit map_t[int];
    map_t m_map;
  endclass
  class ph;
    protected q m_q;
    protected ph m_end_node;
    extern function int add();
  endclass
  function int ph::add();
    foreach (m_end_node.m_q.m_map[x]) add++;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
