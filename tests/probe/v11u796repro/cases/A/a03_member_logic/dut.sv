// v11u796 grid A: a struct member, logic
package up;
  typedef logic [3:0] f0_t;
  typedef f0_t ff_t;
  typedef struct packed { ff_t a; } s_t;
endpackage
module top;
  import up::*;
  s_t x;
endmodule
