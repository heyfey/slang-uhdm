package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    function void tr(g_t guard);
    endfunction
  endclass
endpackage
module top; endmodule
