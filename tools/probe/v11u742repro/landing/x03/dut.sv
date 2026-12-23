package p;
  parameter int W = 8;
  localparam int H = W / 2;
  typedef logic [W-1:0] t_t;
  typedef t_t u_t;
  typedef logic [W*2-1:0] d_t;
  typedef logic [$clog2(W)-1:0] i_t;
  typedef logic [H:1] h_t;
  typedef bit [0:W-1] a_t;
  typedef struct packed { t_t x; i_t i; } s_t;
endpackage
module leaf import p::*; (input u_t a, input d_t d, input i_t i, input h_t h, input a_t aa, input s_t s, input t_t [1:0] pa, output t_t b);
  assign b = a ^ d[W-1:0] ^ {4'b0, h} ^ aa ^ s.x ^ pa[0] ^ pa[1] ^ {5'b0, i};
endmodule
module dut import p::*; (input u_t a, input d_t d, input i_t i, input h_t h, input a_t aa, input s_t s, input t_t [1:0] pa, output t_t b);
  leaf u (.a(a), .d(d), .i(i), .h(h), .aa(aa), .s(s), .pa(pa), .b(b));
endmodule
