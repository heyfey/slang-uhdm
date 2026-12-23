package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
module dut import pc::*; (output logic [K:0] o);
  assign o = '0;
endmodule
