// v11u796 grid I: PA as a child's override
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module ch #(parameter int P = 0);
endmodule
module top;
  import up::*;
  ch #(.P(PA)) u ();
endmodule
