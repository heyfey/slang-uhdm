package up;
  class rt;
    typedef int unsigned q_t;
  endclass
  rt::q_t rq;
endpackage
package ap;
  import up::*;
  int x;
endpackage
module top;
  int y;
  initial y = ap::x;
endmodule
