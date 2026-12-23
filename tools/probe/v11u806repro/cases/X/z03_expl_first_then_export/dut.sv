package pa;
  parameter int N = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::N;
  import pa::*;
  export pb::N;
  parameter int R = N + M;
endpackage
module dut import pc::*; (output int o);
  assign o = R + N;
endmodule
