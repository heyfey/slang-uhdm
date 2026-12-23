package pa;
  parameter int N = 2;
  parameter int M = 5;
endpackage
package pb;
  parameter int N = 16;
endpackage
import pa::*;
module dut
  import pb::N;
(output logic [7:0] o);
  assign o = N;
endmodule
