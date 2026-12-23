package pa;
  parameter int N = 2;
  parameter int M = 5;
endpackage
package pb;
  parameter int N = 16;
endpackage
module dut
  import pb::N;
  import pa::*;
(output logic [7:0] o);
  assign o = N;
endmodule
