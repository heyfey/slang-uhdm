package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    typedef pg#(zfd) a_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(g_t guard);
  endfunction
endpackage
module top; endmodule
