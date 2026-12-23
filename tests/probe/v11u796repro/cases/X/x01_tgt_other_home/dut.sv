// v11u796 grid X: the home of the target typedef (p0 or up), read unqualified under `import p0::*`
package p0;
  typedef bit [3:0] f0_t;
endpackage
package up;
  import p0::*;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  import up::*;
endmodule
