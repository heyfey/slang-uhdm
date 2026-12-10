package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
endpackage
interface bus;
  p::t [3:0] v;
endinterface
module dut(input logic [7:0] a, output logic [7:0] b);
  bus u();
  assign u.v = a;
  assign b = u.v;
endmodule
