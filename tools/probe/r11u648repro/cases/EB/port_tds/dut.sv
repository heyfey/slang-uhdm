package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
module dut import p::*; #(parameter type T = p::t, parameter int N = 4) (
  input p::t
    [N-1:0] a,
  output logic [7:0] b);
  assign b = a;
endmodule
