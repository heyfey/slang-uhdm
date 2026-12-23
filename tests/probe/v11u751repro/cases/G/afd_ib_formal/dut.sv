package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class afd;
    typedef pg#(afd) g_t;
    function void tr(g_t guard);
    endfunction
  endclass
endpackage
module top; endmodule
