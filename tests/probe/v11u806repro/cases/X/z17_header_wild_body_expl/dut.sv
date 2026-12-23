package pa;
  parameter int N = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
module dut import pa::*; (output int o);
  import pb::N;
  assign o = N + M;
endmodule
