package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pb;
  import pa::*;
  export pa::K;
endpackage
package pc;
  import pb::*;
  export *::*;
  parameter int P = K;
endpackage
module dut import pc::*; (output int o);
  assign o = K;
endmodule
