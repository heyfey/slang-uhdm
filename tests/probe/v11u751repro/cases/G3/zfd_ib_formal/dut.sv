package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    T m_context;
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    function void tr(g_t guard);
    endfunction
  endclass
endpackage
module top; endmodule
