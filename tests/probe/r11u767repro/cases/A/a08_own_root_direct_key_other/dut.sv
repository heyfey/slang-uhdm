package p;
  class k;
  endclass
  class ph;
    protected bit m_map[k];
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
