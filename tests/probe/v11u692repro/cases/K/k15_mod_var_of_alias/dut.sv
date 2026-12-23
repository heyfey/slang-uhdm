class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
class po;
  typedef ty::s_t a_t;
endclass
module top; po::a_t x; endmodule
