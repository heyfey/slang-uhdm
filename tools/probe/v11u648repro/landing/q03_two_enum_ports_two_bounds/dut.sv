package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
module dut #(parameter int N = 4) (
  output p::e [N-1:0] a,
  output p::e [N:0] c,
  input logic [9:0] b);
  assign a = b;
  assign c = b;
endmodule
