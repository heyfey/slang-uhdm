package p;
  localparam int unsigned NG = 2;
  localparam int unsigned NF = 3;
  typedef logic [0:NF-1][7:0] row_t;
endpackage
module dut (input logic [1:0] i, output logic [7:0] o);
  typedef p::row_t [0:1] a_t;
  typedef struct packed { a_t m; logic [1:0] k; } s_t;
  localparam s_t M = '{m: '{'{1, 2, 3}, '{4, 5, 6}}, k: 2'd1};
  assign o = M.m[1][i];
endmodule
