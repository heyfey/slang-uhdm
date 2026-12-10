// residue of § pkgEnumArrayTdAgg646 (tools/probe/r11u646repro/README.md)
package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t f_t;
  typedef f_t [0:2] arr_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
