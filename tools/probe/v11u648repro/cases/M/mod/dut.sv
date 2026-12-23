package p;
  typedef logic [1:0] t;
  typedef bit [1:0] bt;
  typedef enum logic [1:0] {A, B} e;
endpackage
module dut import p::*; #(parameter int W = 4) (input logic [15:0] a, output logic [15:0] o);
  typedef struct packed {
    logic [1:0] h;
    t [W-1:0] v;
  } s_t;
  s_t b;
  assign b = a;
  assign o = b;
endmodule
