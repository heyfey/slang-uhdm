package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    extern function g_t tr();
  endclass
  function zfd::g_t zfd::tr();
    return null;
  endfunction
endpackage
module top; endmodule
