package pa;
  parameter int N = 2;
  parameter int M = 5;
endpackage
import pa::N;
module dut
  import pa::*;
(output logic [7:0] o);
  assign o = N + M;
endmodule
