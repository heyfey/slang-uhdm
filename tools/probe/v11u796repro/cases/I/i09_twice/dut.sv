// v11u796 grid I: an importer instantiated twice
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module m1;
  import up::*;
endmodule
module top;
  m1 a ();
  m1 b ();
endmodule
