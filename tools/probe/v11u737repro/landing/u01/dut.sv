package p;
  localparam int unsigned NG = 2;
  localparam int unsigned NF = 3;
  typedef logic [0:NF-1][7:0] row_t;
  typedef logic [7:0] vec_t;
  typedef logic [1:0][0:NF-1][7:0] cube_t;
  typedef row_t [0:NG-1] a_asc_t;
  typedef row_t [NG-1:0] a_desc_t;
  typedef row_t [0:1] a_lit_t;
  typedef vec_t [0:NG-1] a_vec_t;
  typedef cube_t [0:NG-1] a_cube_t;
  typedef a_asc_t [0:1] a_two_t;
  typedef struct packed { a_asc_t m; logic [1:0] k; } s_asc_t;
  typedef struct packed { a_desc_t m; logic k; } s_desc_t;
  typedef struct packed { a_lit_t m; logic k; } s_lit_t;
  typedef struct packed { a_vec_t m; logic k; } s_vec_t;
  typedef struct packed { a_cube_t m; logic k; } s_cube_t;
  typedef struct packed { a_two_t m; logic k; } s_two_t;
  typedef struct packed { a_asc_t m1; a_asc_t m2; } s_dbl_t;
  localparam s_asc_t  C_ASC  = '{m: '{'{1, 2, 3}, '{4, 5, 6}}, k: 2'd1};
  localparam s_desc_t C_DESC = '{m: '{'{1, 2, 3}, '{4, 5, 6}}, k: 1'b1};
  localparam s_lit_t  C_LIT  = '{m: '{'{1, 2, 3}, '{4, 5, 6}}, k: 1'b0};
  localparam s_vec_t  C_VEC  = '{m: '{8'd7, 8'd9}, k: 1'b0};
  localparam s_cube_t C_CUBE = '{m: '{'{'{1, 2, 3}, '{4, 5, 6}}, '{'{7, 8, 9}, '{10, 11, 12}}}, k: 1'b1};
  localparam s_two_t  C_TWO  = '{m: '{'{'{1, 2, 3}, '{4, 5, 6}}, '{'{7, 8, 9}, '{10, 11, 12}}}, k: 1'b1};
  localparam s_dbl_t  C_DBL  = '{m1: '{'{1, 2, 3}, '{4, 5, 6}}, m2: '{'{6, 5, 4}, '{3, 2, 1}}};
endpackage
package q;
  typedef p::row_t [0:1] a_other_t;
  typedef struct packed { a_other_t m; logic k; } s_other_t;
  localparam s_other_t C_OTHER = '{m: '{'{1, 2, 3}, '{4, 5, 6}}, k: 1'b1};
endpackage
module dut #(
  parameter p::s_asc_t   A = p::C_ASC,
  parameter p::s_desc_t  D = p::C_DESC,
  parameter p::s_lit_t   L = p::C_LIT,
  parameter p::s_vec_t   V = p::C_VEC,
  parameter p::s_cube_t  C = p::C_CUBE,
  parameter p::s_two_t   T = p::C_TWO,
  parameter p::s_dbl_t   B = p::C_DBL,
  parameter q::s_other_t O = q::C_OTHER
) (input logic [1:0] i, output logic [7:0] o [9]);
  typedef p::row_t [0:1] a_mod_t;
  typedef struct packed { a_mod_t m; logic k; } s_mod_t;
  localparam s_mod_t M = '{m: '{'{1, 2, 3}, '{4, 5, 6}}, k: 1'b1};
  assign o[0] = A.m[0][i];
  assign o[1] = D.m[1][i];
  assign o[2] = L.m[1][i];
  assign o[3] = V.m[i[0]];
  assign o[4] = C.m[0][1][i];
  assign o[5] = T.m[1][0][i];
  assign o[6] = B.m2[1][i];
  assign o[7] = O.m[0][i];
  assign o[8] = M.m[1][i];
endmodule
