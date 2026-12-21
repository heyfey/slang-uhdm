package p;
  class k;
  endclass
  class a;
    typedef bit map_t[k];
    map_t m_map;
  endclass
  class ph;
    protected a m_a;
    extern function int add();
  endclass
  function int ph::add();
    foreach (m_a.m_map[x]) add++;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
