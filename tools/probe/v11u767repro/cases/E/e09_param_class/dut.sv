package p;
  class ph #(int W = 1);
    typedef bit map_t[int];
    protected map_t m_map;
    protected ph m_end_node;
    extern function int add();
  endclass
  function int ph::add();
    foreach (m_end_node.m_map[x]) add++;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
