package pa;
  parameter int N = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
interface ifc import pa::*; import pb::N; ();
  int v;
  assign v = N + M;
endinterface
module dut(output int o);
  ifc i();
  assign o = i.v;
endmodule
