// pass 571 EP control: the same importer without the shadowing typedef.
package p;
typedef enum logic [1:0] {L0 = 2'b00, L1 = 2'b01, L2 = 2'b10, L3 = 2'b11} lvl_t;
typedef enum logic [2-1:0] {A0 = 2'b00, A1 = 2'b01} e_t;
typedef struct packed {
  e_t f;
  lvl_t level;
  logic [7:0] d;
} s_t;
endpackage
package q;
import p::*;
typedef enum logic [3:0] {P0 = {2'b01, L0}, P1 = {2'b01, L1}} priv_t;
endpackage
module dut(input logic [3:0] i, output logic [3:0] o);
  import q::*;
  assign o = i;
endmodule
