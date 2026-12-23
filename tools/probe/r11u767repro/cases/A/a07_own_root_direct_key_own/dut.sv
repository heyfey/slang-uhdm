package p;
  class ph;
    protected bit m_successors[ph];
    protected ph m_end_node;
    extern function int add();
  endclass
  function int ph::add();
    foreach (m_end_node.m_successors[succ]) add++;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
