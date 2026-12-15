package p;
  localparam int unsigned NG = 2;
  localparam int unsigned NF = 3;
  typedef logic [0:NF-1][7:0] row_t;
  typedef row_t [0:NG-1] a_t;
  typedef struct packed { a_t m1; a_t m2; } s_t;
  localparam s_t C = '{m1: '{'{1, 2, 3}, '{4, 5, 6}}, m2: '{'{6, 5, 4}, '{3, 2, 1}}};
endpackage
module dut #(parameter p::s_t A = p::C) (input logic [1:0] i, output logic [7:0] o);
  assign o = A.m2[1][i];
endmodule
