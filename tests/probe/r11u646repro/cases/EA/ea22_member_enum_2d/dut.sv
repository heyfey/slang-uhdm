// residue of § pkgAggArrMemberListing646 (tools/probe/r11u646repro/README.md)
package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:4][0:1] arr_t;
  typedef struct packed { arr_t m; } s_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
