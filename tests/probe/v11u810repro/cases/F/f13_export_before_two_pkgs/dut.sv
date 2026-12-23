package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int Z = 5;
endpackage
package pc;
  export pa::K;
  export pb::Z;
  import pb::*;
  import pa::*;
endpackage
module dut import pc::*; (output int o);
  assign o = K + Z;
endmodule
