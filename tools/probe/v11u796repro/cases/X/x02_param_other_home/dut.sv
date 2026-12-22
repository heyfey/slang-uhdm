// v11u796 grid X: the parameter's package against its typedef of a typedef's package; a module imports t
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
endpackage
package t;
  import up::*;
  parameter ff_t PT = 2;
endpackage
module top;
  import t::*;
endmodule
