// v11u796 grid X: the parameter's package against its typedef of a typedef's package; a module imports t
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PT = 2;
endpackage
package t;
  import up::*;
endpackage
module top;
  import t::*;
endmodule
