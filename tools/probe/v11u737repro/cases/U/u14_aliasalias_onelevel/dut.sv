package p;
  localparam int unsigned NG = 2;
  typedef logic [7:0] row_t;
  typedef row_t [0:NG-1] b_t;
  typedef b_t [0:1] a_t;
  typedef struct packed { a_t m; logic [1:0] k; } s_t;
  localparam s_t C = '{m: '{'{1, 2}, '{3, 4}}, k: 2'd1};
endpackage
module dut #(parameter p::s_t A = p::C) (input logic i, output logic [7:0] o);
  assign o = A.m[1][i];
endmodule
