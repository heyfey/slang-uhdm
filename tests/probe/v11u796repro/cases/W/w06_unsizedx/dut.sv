// v11u796 grid W: an unsized based literal
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 'h3;
endpackage
module top;
  import up::*;
endmodule
