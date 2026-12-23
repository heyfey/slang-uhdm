package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class bse;
    typedef pg#(bse) g_t;
  endclass
  class zfd extends bse;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(g_t guard);
  endfunction
endpackage
module top; endmodule
