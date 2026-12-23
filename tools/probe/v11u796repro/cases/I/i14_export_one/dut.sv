// v11u796 grid I: an explicit export
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::PA;
  export up::PA;
endpackage
module top;
  import t::*;
endmodule
