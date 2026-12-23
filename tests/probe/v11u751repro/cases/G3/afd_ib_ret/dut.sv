package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    T m_context;
  endclass
  class afd;
    typedef pg#(afd) g_t;
    function g_t tr();
      return null;
    endfunction
  endclass
endpackage
module top; endmodule
