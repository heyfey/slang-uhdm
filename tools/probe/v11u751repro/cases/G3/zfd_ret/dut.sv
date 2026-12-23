package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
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
