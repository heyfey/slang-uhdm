package p;
  class ph;
    typedef bit map_t[int];
    protected map_t m_map;
    protected ph m_end_node;
    extern task add(output int n);
  endclass
  task ph::add(output int n);
    foreach (m_end_node.m_map[x]) n++;
  endtask
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
