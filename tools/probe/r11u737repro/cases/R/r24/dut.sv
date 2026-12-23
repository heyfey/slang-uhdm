package p;
  localparam int unsigned N = 4;
  typedef logic [N-1:0] t_t;
  typedef struct packed {
    t_t A;
  } s_t;
  localparam s_t P = '1;
endpackage
module dut import p::*; #(parameter s_t X = P) (input logic [1:0] j, output logic [3:0] o);
  assign o = X.A;
endmodule
