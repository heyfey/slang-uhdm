package p;
  class ph;
    protected ph m_list[$];
    protected ph m_end_node;
    extern function int add();
  endclass
  function int ph::add();
    foreach (this.m_end_node.m_list[x]) add++;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
