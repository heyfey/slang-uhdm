package pa;
  parameter int N = 2;
  parameter int M = 5;
endpackage
package pc;
  import pa::*;
  import pa::N;
  export pa::N;
  parameter int R = 1;
endpackage
module dut(output logic [7:0] o);
  assign o = 8'd0;
endmodule
