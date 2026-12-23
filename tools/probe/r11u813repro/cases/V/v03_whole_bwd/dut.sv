package b;
  typedef enum {E0, E1, E2 = 7} e_t;
  typedef enum logic [1:0] {L0, L1 = 1, L2 = 2'b10, L3 = 2'd3} l_t;
  typedef enum bit [3:0] {B0 = 4'h3, B1} k_t;
endpackage
package a;
  localparam b::e_t P1 = b::E1;
  localparam b::e_t P2 = b::E2;
  localparam b::l_t P3 = b::L0;
  localparam b::l_t P4 = b::L1;
  localparam b::l_t P5 = b::L2;
  localparam b::l_t P6 = b::L3;
  localparam b::k_t P7 = b::B0;
  localparam b::k_t P8 = b::B1;
endpackage
module top(output int o);
  assign o = 0;
endmodule
