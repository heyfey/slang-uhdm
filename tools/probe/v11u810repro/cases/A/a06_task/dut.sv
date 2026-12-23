package pa;
  parameter int K = 1;
  task automatic t(output int x); x = K; endtask
endpackage
package pc;
  import pa::*;
  export pa::t;
endpackage
module dut import pc::*; (output int o);
  int v;
  initial t(v);
  assign o = v;
endmodule
