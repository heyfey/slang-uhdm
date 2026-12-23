package p;
  class ph;
    typedef bit edges_t[ph];
    protected edges_t m_successors;
    extern function int add(ph f);
  endclass
  function int ph::add(ph f);
    foreach (f.m_successors[succ]) add++;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
