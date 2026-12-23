// v11u796 grid I: an importer instantiated with different overrides
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module m1 #(parameter int W = 1);
  import up::*;
  logic [W-1:0] x;
endmodule
module top;
  m1 #(1) a ();
  m1 #(2) b ();
endmodule
