package up0;
  typedef int unsigned q_t;
endpackage
package up;
  up0::q_t rq;
endpackage
package ap;
  import up::*;
  int x;
endpackage
module top;
  int y;
  initial y = ap::x;
endmodule
