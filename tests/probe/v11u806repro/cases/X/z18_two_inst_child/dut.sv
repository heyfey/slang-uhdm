package pa;
  parameter int N = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
module s import pb::N; import pa::*; (output int o);
  assign o = N;
endmodule
module dut(output int o0, o1);
  s u0(o0);
  s u1(o1);
endmodule
