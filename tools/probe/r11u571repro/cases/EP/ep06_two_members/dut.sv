// pass 571 EP: two members of two enums with operation ranges, one unused enum.
package p;
typedef enum logic [3-1:0] {B0, B1} b_t;
typedef enum logic [2-1:0] {A0 = 2'b00, A1 = 2'b01} e_t;
typedef enum logic [4-1:0] {C0, C1} c_t;
typedef struct packed {
  e_t f;
  b_t g;
} s_t;
endpackage
module dut(input p::s_t i, output logic [4:0] o);
  assign o = i;
endmodule
