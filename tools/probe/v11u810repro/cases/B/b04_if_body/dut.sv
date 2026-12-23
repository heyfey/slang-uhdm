package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
interface ifc();
  import pc::*;
  int v = K;
endinterface
module dut(output int o);
  ifc i();
  assign o = i.v;
endmodule
