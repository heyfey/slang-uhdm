package p;
  class ph;
    typedef int q_t[$];
    protected q_t m_q;
    protected ph m_end_node;
    extern function int add();
  endclass
  function int ph::add();
    foreach (m_end_node.m_q[x]) add++;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
