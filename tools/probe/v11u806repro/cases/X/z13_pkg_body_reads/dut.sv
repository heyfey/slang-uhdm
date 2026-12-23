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
  parameter int R = N + M;
endpackage
module dut(output int o);
  assign o = pc::R;
endmodule
