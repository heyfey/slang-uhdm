package pa;
  parameter int N = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
module dut(output int o);
  import pa::N;
  import pa::*;
  assign o = N + M;
endmodule
