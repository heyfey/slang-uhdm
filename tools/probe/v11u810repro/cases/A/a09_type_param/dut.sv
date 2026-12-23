package pa;
  parameter int K = 1;
  localparam type T = logic [3:0];
endpackage
package pc;
  import pa::*;
  export pa::T;
endpackage
module dut import pc::*; (output T o);
  assign o = '0;
endmodule
