// residue of § pkgAggArrMemberListing646 (tools/probe/r11u646repro/README.md)
package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef struct packed { arr_t m; logic f; } s_t;
endpackage
module dut(input p::s_t x, output logic y);
  assign y = x.f;
endmodule
