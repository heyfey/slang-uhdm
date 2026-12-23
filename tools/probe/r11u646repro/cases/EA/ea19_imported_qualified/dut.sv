// residue of § pkgEnumArrayTdAgg646 (tools/probe/r11u646repro/README.md)
package q;
  typedef enum logic [1:0] {A, B, C} e_t;
endpackage
package p;
  import q::*;
  typedef q::e_t [0:2] arr_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
