package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
package pz;
  parameter int Z = 9;
endpackage
module dut(output int o);
  import pc::*;
  import pz::*;
  assign o = 1;
endmodule
