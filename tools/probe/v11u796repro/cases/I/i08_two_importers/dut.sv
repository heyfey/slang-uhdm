// v11u796 grid I: two importer modules
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module m1;
  import up::*;
endmodule
module m2;
  import up::*;
endmodule
module top;
  m1 a ();
  m2 b ();
endmodule
