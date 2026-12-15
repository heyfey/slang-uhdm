package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class afd;
    typedef pg#(afd) g_t;
    extern function g_t tr();
  endclass
  function afd::g_t afd::tr();
    return null;
  endfunction
endpackage
module top; endmodule
