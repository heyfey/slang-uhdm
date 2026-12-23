package p;
  class pg #(type T=int);
    T m_context;
  endclass
  typedef pg#(byte) pkg_g_t;
  class zfd;
    typedef pg#(int) g_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(g_t guard);
  endfunction
endpackage
module top; endmodule
