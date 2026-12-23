package pa;
  parameter int N = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
program pr import pa::*; import pb::N; (output int o);
  assign o = N + M;
endprogram
module dut(output int o);
  pr p(o);
endmodule
