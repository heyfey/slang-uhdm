package pk;
  typedef struct packed { logic [4:0] m5; logic [3:0] m4; logic [7:0] m8; logic [1:0] m2; } s_t;
endpackage
module leaf #(parameter bit A = 1'b1, parameter bit B = 1'b0, parameter int N = 3,
              parameter logic [3:0] V = 4'b1010) (output pk::s_t o);
  localparam pk::s_t CFG = '{
    m5: {A && B, A || B, !A, N > 2},
    m4: {&V, |V, ^V, ~^V},
    m8: {A, B, N == 3, N != 3, 2'b10},
    m2: {A && (N < 4), B || !A, A}
  };
  assign o = CFG;
endmodule
module top (output pk::s_t o0, o1, o2);
  leaf u0 (.o(o0));
  leaf #(.A(1'b0), .B(1'b1)) u1 (.o(o1));
  leaf #(.N(7), .V(4'hf)) u2 (.o(o2));
endmodule
