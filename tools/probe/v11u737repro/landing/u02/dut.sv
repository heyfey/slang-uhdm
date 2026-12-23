package p;
  localparam int unsigned NG = 2;
  localparam int unsigned NF = 4;
  typedef enum logic [0:0] {GA = 0, GB = 1} g_e;
  typedef enum logic [1:0] {F0 = 0, F1 = 1, F2 = 2, F3 = 3} f_e;
  typedef logic [0:NF-1][7:0] row_t;
  typedef row_t [0:NG-1] tab_t;
  typedef struct packed { tab_t m; logic [3:0] k; } s_t;
  localparam s_t C1 = '{m: '{'{1, 2, 3, 4}, '{5, 6, 7, 8}}, k: 4'h3};
  localparam s_t C2 = '{m: '{'{8, 7, 6, 5}, '{4, 3, 2, 1}}, k: 4'hc};
  localparam int IDX = 1;
endpackage
package e2;
  typedef enum logic [0:0] {XA = 0, XB = 1} x_e;
endpackage
module rd import p::*; #(parameter s_t S = C1) (input f_e f, input g_e g, output logic [7:0] o [12]);
  localparam int LI = 1;
  assign o[0] = S.m[p::GA][f];
  assign o[1] = S.m[p::GB][p::F2];
  assign o[2] = S.m[GA][f];
  assign o[3] = S.m[GB][F1];
  assign o[4] = S.m[1][f];
  assign o[5] = S.m[LI][f];
  assign o[6] = S.m[p::IDX][f];
  assign o[7] = S.m[e2::XB][f];
  assign o[8] = S.m[g][f];
  assign o[9] = S.m[p::GB][f][3:0] + 8'd1;
  always_comb o[10] = S.m[p::GA][f];
  for (genvar k = 0; k < 1; k++) begin : gl
    assign o[11] = S.m[p::GB][f];
  end
endmodule
module dut (input p::f_e f, input p::g_e g, output logic [7:0] a [12], output logic [7:0] b [12], output logic [7:0] c [12]);
  rd u0 (.f(f), .g(g), .o(a));
  rd u1 (.f(f), .g(g), .o(b));
  rd #(.S(p::C2)) u2 (.f(f), .g(g), .o(c));
endmodule
