// v11u796 grid I: a package importing home with its own parameter of the type
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
  parameter ff_t PT = 2;
endpackage
module top;
  import t::*;
endmodule
