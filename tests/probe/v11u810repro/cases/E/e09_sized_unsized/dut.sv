package pa;
  parameter logic [7:0] K = 8'hA5;
  parameter M = 'h3;
endpackage
package pc;
  import pa::*;
  export pa::K;
  export pa::M;
endpackage
module dut import pc::*; (output int o);
  assign o = K + M;
endmodule
