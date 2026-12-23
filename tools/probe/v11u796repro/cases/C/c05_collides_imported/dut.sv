// v11u796 grid C: two packages declare the head name ff_t over a bit target; up2 sorts after up
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
package up2;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PB = 1;
endpackage
module top;
  import up::*;
  import up2::PB;
endmodule
