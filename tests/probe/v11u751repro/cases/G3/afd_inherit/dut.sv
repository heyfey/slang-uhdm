package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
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
