package p;
  localparam int unsigned NG = 2;
  localparam int unsigned NF = 3;
  typedef logic [0:NF-1][7:0] row_t;
  typedef row_t [0:NG-1] b_t;
  typedef b_t [0:1] a_t;
  typedef struct packed { a_t m; logic [1:0] k; } s_t;
  localparam s_t C = '{m: '{'{'{1, 2, 3}, '{4, 5, 6}}, '{'{7, 8, 9}, '{10, 11, 12}}}, k: 2'd1};
endpackage
module dut #(parameter p::s_t A = p::C) (input logic [1:0] i, output logic [7:0] o);
  assign o = A.m[1][0][i];
endmodule
