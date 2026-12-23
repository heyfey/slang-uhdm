package p;
  localparam int unsigned N = 2;
  typedef logic [7:0] f_t;
  typedef f_t [0:N-1] a_t;
  typedef struct packed {
    logic [N-1:0][7:0] A;
    logic [7:0] B;
  } s_t;
  localparam s_t P = '{A: '{1, 2}, B: 8'h5};
endpackage
module dut #(parameter p::s_t X = p::P) (input logic j, output logic [7:0] o);
  assign o = X.A[j];
endmodule
