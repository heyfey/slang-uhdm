package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
module m #(parameter int N = 4) (
  input logic [7:0] a,
  output logic [7:0] b);
  p::t [N-1:0] v;
  assign v = a;
  assign b = v;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b, output logic [7:0] c);
  m #(.N(4)) u0 (.a(a), .b(b));
  m #(.N(2)) u1 (.a(a), .b(c));
endmodule
