package pa;
  parameter int N = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pz;
  parameter int N = 5;
endpackage
module dut import pa::*; import pz::*; import pb::N; (output int o);
  assign o = N + M;
endmodule
