package pk;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } in_t;
  typedef struct packed { logic v; e_t e; in_t n; logic [7:0] w; } s_t;
  parameter s_t P_MEM = '{v: 1'b1, e: E1, n: '{a: 4'h3, b: 4'h4}, w: 8'h5a};
  parameter in_t P_DEF = '{default: '0};
  parameter s_t P_MIX = '{v: 1'b1, e: E2, default: '0};
  parameter in_t P_TYPE = '{a: 4'h1, default: '0};
  parameter in_t P_POS = '{4'h1, 4'h2};
  parameter in_t P_ARR [3] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}, '{default: '1}};
  parameter in_t P_ARR2 [2][2] = '{'{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}}, '{'{a: 4'h5, b: 4'h6}, '{a: 4'h7, b: 4'h8}}};
  parameter in_t P_DARR [2] = '{default: '1};
  parameter in_t P_PARR [2] = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}};
  parameter s_t P_SARR [2] = '{'{v: 1'b0, e: E0, n: '{a: 4'h1, b: 4'h2}, w: 8'h01}, '{v: 1'b1, e: E1, n: '{default: '0}, w: 8'h02}};
endpackage
module dut import pk::*; (input logic [1:0] i, output s_t o0, output in_t o1, output s_t o2, output in_t o3, o4, o5, o6, o7, o8, output s_t o9);
  assign o0 = P_MEM;
  assign o1 = P_DEF;
  assign o2 = P_MIX;
  assign o3 = P_TYPE;
  assign o4 = P_POS;
  assign o5 = P_ARR[i];
  assign o6 = P_ARR2[i[0]][i[1]];
  assign o7 = P_DARR[i[0]];
  assign o8 = P_PARR[i[0]];
  assign o9 = P_SARR[i[0]];
endmodule
module top (input logic [1:0] i, output logic [18:0] a0, a2, a9, b0, b2, b9, output logic [7:0] a1, b1, a3, a4, a5, a6, a7, a8, b3, b4, b5, b6, b7, b8);
  dut x0 (i, a0, a1, a2, a3, a4, a5, a6, a7, a8, a9);
  dut x1 (~i, b0, b1, b2, b3, b4, b5, b6, b7, b8, b9);
endmodule
