class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
class po #(int N = 1);
  typedef ty::s_t a_t;
  a_t m;
endclass
module top; po#(2) h; endmodule
