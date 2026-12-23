package pa;
  parameter int N = 2;
  parameter int M = 5;
endpackage
package pb;
  parameter int N = 16;
endpackage
module sub
  import pa::*;
  import pb::N;
(output logic [7:0] o);
  assign o = N;
endmodule
module dut(output logic [7:0] o1, o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
endmodule
