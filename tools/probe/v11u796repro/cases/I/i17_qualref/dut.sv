// v11u796 grid I: home nobody imports, a qualified read
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  logic [3:0] x;
  assign x = up::PA;
endmodule
