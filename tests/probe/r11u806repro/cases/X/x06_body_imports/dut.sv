package pa;
  parameter int N = 2;
  parameter int M = 5;
endpackage
package pb;
  parameter int N = 16;
endpackage
module dut(output logic [7:0] o);
  import pa::*;
  import pb::N;
  assign o = N;
endmodule
