package p;
  localparam int unsigned NG = 2;
  localparam int unsigned NF = 3;
  typedef logic [0:NF-1][7:0] row_t;
  typedef row_t [0:NG-1] a_t;
  typedef logic [NG-1:0][7:0] v_t;
  typedef struct packed { a_t m; v_t w; } s_t;
  localparam s_t C = '{m: '{'{1, 2, 3}, '{4, 5, 6}}, w: '{8'd7, 8'd9}};
  localparam s_t C2 = '{m: '{'{6, 5, 4}, '{3, 2, 1}}, w: '{8'd1, 8'd2}};
endpackage
module c #(parameter p::s_t S = p::C) (input logic [1:0] i, output logic [7:0] o);
  assign o = S.m[1][i] ^ S.w[i[0]];
endmodule
module d #(parameter p::s_t S = p::C) (input logic [1:0] i, output logic [7:0] o);
  assign o = S.m[0][i];
endmodule
module dut #(parameter p::s_t A = p::C, parameter p::s_t B = p::C2) (input logic [1:0] i, output logic [7:0] o [3]);
  assign o[0] = A.m[1][i];
  assign o[1] = B.m[0][i];
endmodule
