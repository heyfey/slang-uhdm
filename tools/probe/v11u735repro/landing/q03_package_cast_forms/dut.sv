package pc;
  parameter int unsigned W = 4*8;
  parameter int unsigned HALF = 16;
  parameter logic [15:0] LO = 16'h1234;
  parameter logic [7:0] HI = 8'hab;
  typedef struct packed { logic en; logic [1:0] k; } sub_t;
  typedef struct packed { logic m; logic [W-1:0] pre; sub_t sub; } cfg_t;
  parameter sub_t SUBC = '{en: 1'b1, k: 2'd2};
  parameter cfg_t K1 = '{m: 1'b0, pre: W'({HI, LO}), sub: SUBC};
  parameter cfg_t K2 = '{m: 1'b0, pre: 32'({HI, LO}), sub: '{en: 1'b0, k: 2'(HI)}};
  parameter cfg_t K3 = '{m: 1'b0, pre: W'(LO + 16'd1), sub: '{en: 1'b0, k: 2'd1}};
  parameter cfg_t K4 = '{m: 1'b0, pre: {HALF'(HI), LO}, sub: '{en: 1'b0, k: 2'd1}};
  parameter cfg_t K5 = '{m: 1'b0, pre: {2{LO}}, sub: '{en: 1'b0, k: 2'd1}};
  parameter cfg_t K6 = '{m: 1'(HI), pre: signed'(LO), sub: '{en: 1'b0, k: 2'd1}};
  parameter cfg_t K7 = '{1'b1, W'({HI, LO}), '{1'b0, 2'd3}};
  parameter cfg_t K8 = '{default: '0};
endpackage
module m #(
  parameter pc::cfg_t A [1] = '{pc::K1},
  parameter pc::cfg_t B [1] = '{pc::K2},
  parameter pc::cfg_t C [1] = '{pc::K3},
  parameter pc::cfg_t D [1] = '{pc::K4},
  parameter pc::cfg_t E [1] = '{pc::K5},
  parameter pc::cfg_t F [1] = '{pc::K6},
  parameter pc::cfg_t G [1] = '{pc::K7},
  parameter pc::cfg_t H [1] = '{pc::K8}
) (output logic [35:0] o [8]);
  assign o[0] = A[0];
  assign o[1] = B[0];
  assign o[2] = C[0];
  assign o[3] = D[0];
  assign o[4] = E[0];
  assign o[5] = F[0];
  assign o[6] = G[0];
  assign o[7] = H[0];
endmodule
module dut (output logic [35:0] o [8]);
  m u (.o(o));
endmodule
