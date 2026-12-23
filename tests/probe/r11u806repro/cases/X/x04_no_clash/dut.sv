package pa;
  parameter int K = 2;
  parameter int M = 5;
endpackage
package pb;
  parameter int N = 16;
endpackage
module dut
  import pa::*;
  import pb::N;
(output logic [7:0] o);
  assign o = N;
endmodule
