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
  export pb::N;
endpackage
package pd;
  import pa::*;
  import pc::N;
  export pc::N;
  parameter int R = N;
endpackage
module dut import pd::*; (output int o);
  assign o = R + N;
endmodule
