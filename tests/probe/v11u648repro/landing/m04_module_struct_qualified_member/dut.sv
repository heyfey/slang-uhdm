package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
module dut #(parameter int N = 4) (input logic [9:0] a, output logic [9:0] b);
  typedef struct packed {
    logic [1:0] h;
    p::t [N-1:0] v;
  } s_t;
  s_t x;
  assign x = a;
  assign b = x;
endmodule
