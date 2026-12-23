// residue of § pkgEnumArrayTdAgg646 (tools/probe/r11u646repro/README.md)
package p;
  typedef logic [1:0] e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut(input p::arr_t x, output logic y);
  assign y = x[0][0];
endmodule
