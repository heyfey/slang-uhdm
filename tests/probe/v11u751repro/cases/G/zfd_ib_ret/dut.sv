package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    function g_t tr();
      return null;
    endfunction
  endclass
endpackage
module top; endmodule
