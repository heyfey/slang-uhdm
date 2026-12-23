package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    T m_context;
  endclass
  class afd;
    typedef pg#(int) g_t;
    extern function void tr(g_t guard);
  endclass
  function void afd::tr(g_t guard);
  endfunction
endpackage
package q9;
  import p::*;
  typedef pg#(int) pkg_g_t;
endpackage
module top; endmodule
