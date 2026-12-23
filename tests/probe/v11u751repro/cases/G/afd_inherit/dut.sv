package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class bse;
    typedef pg#(bse) g_t;
  endclass
  class afd extends bse;
    extern function void tr(g_t guard);
  endclass
  function void afd::tr(g_t guard);
  endfunction
endpackage
module top; endmodule
