class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
typedef ty::s_t u_t;
class po;
  typedef ty::s_t a_t;
  a_t m;
endclass
module top; po h; u_t g; endmodule
