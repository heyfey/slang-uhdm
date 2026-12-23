// pass 571 EP: the member's type is a plain logic typedef with an operation range.
package p;
typedef logic [2-1:0] w_t;
typedef struct packed {
  w_t f;
  logic [7:0] d;
} s_t;
endpackage
module dut(input p::s_t i, output logic [9:0] o);
  assign o = i;
endmodule
