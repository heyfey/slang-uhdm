// pass 571 EP: rp32's shape: the importer declares its own s_t, shadowing p::s_t.
package p;
typedef enum logic [2-1:0] {A0 = 2'b00, A1 = 2'b01} e_t;
typedef struct packed {
  e_t f;
  logic [7:0] d;
} s_t;
endpackage
package q;
import p::*;
typedef logic [12-1:0] s_t;
endpackage
module dut(input logic [11:0] i, output logic [11:0] o);
  import q::*;
  s_t t;
  assign t = i;
  assign o = t;
endmodule
