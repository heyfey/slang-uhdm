package b;
  typedef enum {E0, E1, E2 = 7} e_t;
  typedef enum logic [1:0] {L0, L1 = 1, L2 = 2'b10, L3 = 2'd3} l_t;
  typedef enum bit [3:0] {B0 = 4'h3, B1} k_t;
  localparam int K = 5;
  localparam K2 = 6;
  typedef struct packed { e_t e1; e_t e2; l_t l0; l_t l1; l_t l2; l_t l3; k_t b0; k_t b1; int k; int k2; } s_t;
endpackage
package a;
  localparam b::s_t P = '{e1: b::E1, e2: b::E2, l0: b::L0, l1: b::L1, l2: b::L2, l3: b::L3,
                          b0: b::B0, b1: b::B1, k: b::K, k2: b::K2};
endpackage
module top(output int o);
  assign o = 0;
endmodule
