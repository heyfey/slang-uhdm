package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class afd;
    typedef pg#(afd) g_t;
    typedef pg#(afd) a_t;
    extern function void tr(g_t guard);
  endclass
  function void afd::tr(g_t guard);
  endfunction
endpackage
module top; endmodule
