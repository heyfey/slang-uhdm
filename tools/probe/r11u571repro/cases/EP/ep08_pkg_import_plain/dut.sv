// pass 571 EP control: the wildcard importer, the enum range written `[1:0]`.
package p;
typedef enum logic [1:0] {A0 = 2'b00, A1 = 2'b01} e_t;
typedef struct packed {
  e_t f;
  logic [7:0] d;
} s_t;
endpackage
package q;
import p::*;
typedef logic [3:0] w_t;
endpackage
module dut(input logic [3:0] i, output logic [3:0] o);
  import q::*;
  w_t t;
  assign t = i;
  assign o = t;
endmodule
