package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
package pq;
  import pc::*;
  class C;
    int v = K;
  endclass
endpackage
module dut(output int o);
  import pq::*;
  C c;
  assign o = 1;
endmodule
