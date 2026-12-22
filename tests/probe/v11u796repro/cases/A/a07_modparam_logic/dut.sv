// v11u796 grid A: a module's own parameter of the type, logic
package up;
  typedef logic [3:0] f0_t;
  typedef f0_t ff_t;
endpackage
module top;
  import up::*;
  parameter ff_t MP = 1;
endmodule
