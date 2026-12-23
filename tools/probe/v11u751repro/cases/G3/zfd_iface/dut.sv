package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    T m_context;
  endclass
  interface class ic;
  endclass
  class zfd;
    typedef ic g_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(g_t guard);
  endfunction
endpackage
module top; endmodule
