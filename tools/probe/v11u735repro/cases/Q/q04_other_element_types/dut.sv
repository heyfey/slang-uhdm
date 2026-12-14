package pd;
  parameter int unsigned W = 4*8;
  parameter logic [15:0] LO = 16'h1234;
  parameter logic [7:0] HI = 8'hab;
  typedef enum logic [1:0] { M0 = 2'd0, M1 = 2'd1 } mode_e;
  typedef struct packed { logic m; logic [W-1:0] pre; mode_e mode; } cfg_t;
  typedef union packed { logic [34:0] raw; cfg_t c; } u_t;
  parameter cfg_t C1 = '{m: 1'b0, pre: W'({HI, LO}), mode: M1};
  parameter cfg_t C2 = '{m: 1'b1, pre: W'(LO), mode: M0};
  parameter logic [W-1:0] V1 = W'({HI, LO});
  parameter logic [W-1:0] V2 = W'(LO);
  parameter mode_e E1 = M1;
  parameter u_t U1 = 35'h5;
endpackage
module m #(
  parameter logic [31:0] V [2] = '{pd::V1, pd::V2},
  parameter pd::mode_e E [1] = '{pd::E1},
  parameter pd::cfg_t T [1][2] = '{'{pd::C1, pd::C2}},
  parameter pd::cfg_t [1:0] P = {pd::C1, pd::C2},
  parameter pd::u_t U [1] = '{pd::U1},
  parameter int unsigned N [2] = '{pd::W, 7},
  parameter pd::cfg_t Q [0:0] = '{pd::C2}
) (output logic [31:0] a, output logic [1:0] b, output logic [34:0] c, d, e, f, output logic [31:0] g);
  assign a = V[0];
  assign b = E[0];
  assign c = T[0][1];
  assign d = P[1];
  assign e = U[0];
  assign g = N[0];
  assign f = Q[0];
endmodule
module dut (output logic [31:0] a, output logic [1:0] b, output logic [34:0] c, d, e, f, output logic [31:0] g);
  m u (.a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g));
endmodule
