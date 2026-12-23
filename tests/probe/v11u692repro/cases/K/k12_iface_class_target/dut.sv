interface class ic; endclass
class ty;
  typedef ic s_t;
endclass
class po;
  typedef ty::s_t a_t;
  a_t m;
endclass
module top; po h; endmodule
