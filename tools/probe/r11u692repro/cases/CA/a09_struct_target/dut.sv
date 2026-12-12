package p;
  class sh; int v; endclass
  class ty;
    typedef struct packed { logic [3:0] f; } s_t;
  endclass
  class po;
    typedef ty::s_t a_t;
    a_t m;
  endclass
endpackage
module top; import p::*; po h; endmodule
