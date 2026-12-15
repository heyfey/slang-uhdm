package p;
  localparam int unsigned N = 4;
  localparam int unsigned M = 2;
  typedef logic [N-1:0][M-1:0][N-1:0][7:0] t_t;
  typedef struct packed {
    t_t A;
    logic [7:0] B;
  } s_t;
endpackage
module dut (input p::s_t i, output logic [7:0] o);
  assign o = i.B;
endmodule
