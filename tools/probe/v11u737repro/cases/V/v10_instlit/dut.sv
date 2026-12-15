package p;
  localparam int unsigned NG = 2;
  localparam int unsigned NF = 3;
  typedef logic [0:NF-1][7:0] row_t;
  typedef row_t [0:NG-1] tab_t;
  typedef struct packed { tab_t m; logic [1:0] k; } s_t;
  localparam row_t ROW_A = '{1, 2, 3};
  localparam row_t ROW_B = '{4, 5, 6};
  localparam s_t P = '{m: '{'{1, 2, 3}, '{4, 5, 6}}, k: 2'd1};
endpackage
module ch #(parameter p::s_t S = p::s_t'(0)) (input logic [1:0] i, output logic [7:0] o);
  assign o = S.m[1][i];
endmodule
module dut (input logic [1:0] i, output logic [7:0] o);
  ch #(.S('{m: '{'{1, 2, 3}, '{4, 5, 6}}, k: 2'd1})) c0 (.i(i), .o(o));
endmodule
