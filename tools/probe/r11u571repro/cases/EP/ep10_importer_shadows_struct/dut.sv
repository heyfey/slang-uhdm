// pass 571 EP residue (rp32 r5p_*): a package importer shadows the imported
// struct with its own typedef; the enum member of the struct reads golden-folded.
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
typedef logic [12-1:0] s_t;
endpackage
module dut(input logic [3:0] i, output logic [3:0] o);
  import q::*;
  assign o = i;
endmodule
