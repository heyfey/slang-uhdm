package p;
  class pg #(type T=int);
    T m_context;
  endclass
  class zfd;
    typedef pg#(zfd) g_t;
    extern task tr(g_t guard);
  endclass
  task zfd::tr(g_t guard);
  endtask
endpackage
module top; endmodule
