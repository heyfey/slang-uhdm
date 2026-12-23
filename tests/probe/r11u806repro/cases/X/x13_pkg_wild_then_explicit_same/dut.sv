package pa;
  parameter int N = 2;
  parameter int M = 5;
endpackage
package pc;
  import pa::*;
  import pa::N;
  parameter int R = N + M;
endpackage
module dut(output logic [7:0] o);
  assign o = 8'd0;
endmodule
