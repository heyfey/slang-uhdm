package p;
  class pg #(type T=int);
    typedef pg#(T) this_type;
    T m_context;
  endclass
  class afd;
    typedef pg#(afd) g_t;
    extern task tr(g_t guard);
  endclass
  task afd::tr(g_t guard);
  endtask
endpackage
module top; endmodule
