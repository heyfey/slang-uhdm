package p;
  typedef logic [1:0] t;
  parameter int PW = 3;
endpackage
interface ifc #(parameter int N = 3);
  p::t [N-1:0] v;
endinterface
module dut (input logic [7:0] a, output logic [7:0] b);
  ifc u();
  assign u.v = a;
  assign b = u.v;
endmodule
