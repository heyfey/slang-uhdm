class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
class outer;
  class po;
    typedef ty::s_t a_t;
    a_t m;
  endclass
  po h;
endclass
module top; outer o; endmodule
