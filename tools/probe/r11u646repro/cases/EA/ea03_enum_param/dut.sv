// residue of § pkgEnumArrayTdAgg646 (tools/probe/r11u646repro/README.md)
package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut(output logic [1:0] y);
  localparam p::arr_t P = {p::A, p::B, p::C};
  assign y = P[0];
endmodule
