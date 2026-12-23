package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int Z = 5;
endpackage
package pc;
  import pa::*;
  import pb::Z;
  export pb::Z;
endpackage
module dut import pc::*; (output int o);
  assign o = Z;
endmodule
