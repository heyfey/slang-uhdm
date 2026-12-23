package pa;
  parameter int N = 2;
  parameter int M = 5;
endpackage
package pb;
  parameter int N = 16;
endpackage
package pc;
  import pa::*;
  import pb::N;
  parameter int R = N + 1;
endpackage
module dut(output logic [7:0] o);
  assign o = pc::R;
endmodule
