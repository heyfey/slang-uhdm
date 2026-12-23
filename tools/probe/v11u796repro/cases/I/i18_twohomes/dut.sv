// v11u796 grid I: two home packages with one typedef name
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
package up2;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PB = 2;
endpackage
module top;
  import up::*;
  import up2::PB;
endmodule
