package p;
  class ph;
    typedef bit map_t[int];
    protected map_t m_map;
  endclass
  class d extends ph;
    protected ph m_p;
    extern function int add();
  endclass
  function int d::add();
    foreach (m_p.m_map[x]) add++;
  endfunction
endpackage
module top;
  p::d h;
  initial h = new;
endmodule
