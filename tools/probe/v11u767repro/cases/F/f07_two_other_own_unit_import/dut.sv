package p;
  typedef class ph;
  class q;
    ph m_back;
  endclass
  class ph;
    typedef bit map_t[int];
    map_t m_map;
    protected q m_q;
    extern function int add();
  endclass
  function int ph::add();
    foreach (m_q.m_back.m_map[x]) add++;
  endfunction
endpackage
import p::*;
module top;
  p::ph h;
  initial h = new;
endmodule
