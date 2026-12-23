package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::N;
  export pb::N;
endpackage
interface ifc();
  import pc::N;
  int v = N;
endinterface
module dut(output int o);
  ifc i();
  assign o = i.v;
endmodule
