// v11u796 grid X: the target in p0, the head and parameter in up, a package imports up (definition listing)
package p0;
  typedef bit [3:0] f0_t;
endpackage
package up;
  import p0::*;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
endpackage
module top;
  import t::*;
endmodule
