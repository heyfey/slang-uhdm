package p;
  class ph;
    typedef bit map_t[int];
    protected map_t m_map;
    protected ph m_end_node;
    function int add();
      foreach (this.m_end_node.m_map[x]) add++;
    endfunction
  endclass
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
