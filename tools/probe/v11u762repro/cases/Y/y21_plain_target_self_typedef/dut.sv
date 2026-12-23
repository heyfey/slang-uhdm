package p;
  class pg;
    typedef pg this_type;
  endclass
  class zfd;
    typedef pg g_t;
    extern function void tr(g_t guard);
  endclass
  function void zfd::tr(zfd::g_t guard);
  endfunction
endpackage
module top; p::zfd h; initial h = new; endmodule
