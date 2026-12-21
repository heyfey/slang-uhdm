package p;
  class oth #(type T=int);
  endclass
  class pg #(type T=int);
    typedef oth#(T) o_t;
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(zfd::g_t guard);
  endfunction
endpackage
module top; p::zfd h; initial h = new; endmodule
