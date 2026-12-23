package pa;
  parameter int N = 2;
  parameter int M = 5;
  typedef logic [N-1:0] n_t;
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
