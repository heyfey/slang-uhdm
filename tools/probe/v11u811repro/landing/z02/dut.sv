package r;
  typedef struct packed { logic [7:0] lo; logic hi; } c_t;
  typedef c_t row_t [1:0];
  parameter c_t D0 = '{lo: 8'h11, hi: 1'b0};
  parameter c_t D1 = '{lo: 8'hEE, hi: 1'b1};
endpackage
module y02 import r::*; #(
  parameter int N = 3,
  parameter c_t A [N] = '{default: D0},
  parameter c_t B [N-1:0] = '{1: D1, default: D0},
  parameter row_t C = '{default: D1},
  parameter c_t M [1:0][0:1] = '{default: D1}
) (input logic s, output logic [8:0] y, output logic [8:0] z);
  localparam c_t E [2] = '{0: '{lo: 8'h7, hi: 1'b1}, 1: D0};
  assign y = s ? A[0] : B[1];
  assign z = C[1] ^ M[1][0] ^ E[0];
endmodule
