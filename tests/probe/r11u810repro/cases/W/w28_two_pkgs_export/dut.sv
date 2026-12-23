package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int K = 3;
  parameter int N = 4;
endpackage
package pc;
  import pa::*;
  import pb::*;
  export pb::K;
endpackage
module dut import pc::*; (output int o);
  assign o = K;
endmodule
