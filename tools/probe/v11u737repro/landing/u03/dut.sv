package p;
  localparam int unsigned NG = 2;
  localparam int unsigned NF = 3;
  typedef logic [0:NF-1][7:0] row_t;
  typedef row_t [0:NG-1] tab_t;
  typedef struct packed { tab_t m; logic [1:0] k; } s_t;
  localparam row_t ROW_A = '{1, 2, 3};
  localparam row_t ROW_B = '{4, 5, 6};
  localparam s_t P_ROWS   = '{m: '{'{1, 2, 3}, '{4, 5, 6}}, k: 2'd1};
  localparam s_t P_SIZED  = '{m: '{'{8'd1, 8'd2, 8'd3}, '{8'd4, 8'd5, 8'd6}}, k: 2'd1};
  localparam s_t P_ZERO   = '{m: '0, k: 2'd0};
  localparam s_t P_CAST   = s_t'(0);
  localparam s_t P_HEX    = '{m: 48'h0102_0304_0506, k: 2'd3};
  localparam s_t P_POS    = '{'{'{1, 2, 3}, '{4, 5, 6}}, 2'd1};
  localparam s_t P_ROWP   = '{m: '{ROW_A, ROW_B}, k: 2'd1};
  localparam s_t P_DEFALL = '{default: '0};
endpackage
module ch #(parameter p::s_t S = p::P_ROWS) (input logic [1:0] i, output logic [7:0] o);
  assign o = S.m[1][i];
endmodule
module dut #(parameter p::s_t H = p::P_SIZED) (input logic [1:0] i, output logic [7:0] o [10]);
  localparam p::s_t LP = '{m: '{'{9, 8, 7}, '{6, 5, 4}}, k: 2'd0};
  ch c0 (.i(i), .o(o[0]));
  ch #(.S(p::P_SIZED)) c1 (.i(i), .o(o[1]));
  ch #(.S(p::P_ZERO)) c2 (.i(i), .o(o[2]));
  ch #(.S(p::P_CAST)) c3 (.i(i), .o(o[3]));
  ch #(.S(p::P_HEX)) c4 (.i(i), .o(o[4]));
  ch #(.S(p::P_POS)) c5 (.i(i), .o(o[5]));
  ch #(.S(p::P_ROWP)) c6 (.i(i), .o(o[6]));
  ch #(.S(p::P_DEFALL)) c7 (.i(i), .o(o[7]));
  ch #(.S('{m: '{'{1, 1, 1}, '{2, 2, 2}}, k: 2'd1})) c8 (.i(i), .o(o[8]));
  assign o[9] = H.m[0][i] ^ LP.m[1][i];
endmodule
