package up;
  class rt;
    typedef string s_t;
  endclass
  rt::s_t sv;
endpackage
package ap;
  import up::*;
  int x;
endpackage
module top;
  int y;
  initial y = ap::x;
endmodule
