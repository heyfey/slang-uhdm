// pass 571 EP: the package struct is used by no module.
package p;
typedef enum logic [2-1:0] {A0 = 2'b00, A1 = 2'b01} e_t;
typedef struct packed {
  e_t f;
  logic [7:0] d;
} s_t;
endpackage
module dut(input logic [9:0] i, output logic [9:0] o);
  assign o = i;
endmodule
