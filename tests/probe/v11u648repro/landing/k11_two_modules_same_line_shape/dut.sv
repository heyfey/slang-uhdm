package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
endpackage
module child(input logic [7:0] a, output logic [7:0] b);
  p::t [3:0] v;
  assign v = a;
  assign b = v;
endmodule
module dut(input logic [7:0] a, output logic [7:0] b);
  p::t [3:0] v;
  logic [7:0] m;
  child c(.a(a), .b(m));
  assign v = m;
  assign b = v;
endmodule
