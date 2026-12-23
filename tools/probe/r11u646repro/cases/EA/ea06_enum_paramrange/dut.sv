// residue of § pkgEnumArrayTdAgg646 (tools/probe/r11u646repro/README.md)
package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int N = 3;
  typedef e_t [0:N-1] arr_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
