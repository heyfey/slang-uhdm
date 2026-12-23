package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    extern function void tr();
  endclass
  function void zfd::tr();
    g_t l;
  endfunction
endpackage
module top; endmodule
