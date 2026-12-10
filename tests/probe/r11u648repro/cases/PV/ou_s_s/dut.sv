package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
module dut import p::*; #(parameter int N = 4) (
  output p::s
    [N-1:0] a,
  input logic [7:0] b);
  assign a = b;
endmodule
