package p;
  typedef enum logic [1:0] {E0 = 0, E1 = 1, E2 = 2, E3 = 3} e_t;
  localparam int K = 2;
  typedef struct packed {
    logic [3:0][7:0] A;
    logic [1:0] C;
  } s_t;
endpackage
module dut import p::*; (input p::s_t i, input logic [1:0] j, output logic [7:0] o);
  assign o = i.A[p::E1];
endmodule
