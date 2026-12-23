package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    this_type nxt;
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(zfd::g_t guard);
  endfunction
endpackage
module top; p::zfd h; initial h = new; endmodule
