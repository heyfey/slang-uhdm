// residue of § pkgAggArrMemberListing646 (tools/probe/r11u646repro/README.md)
package p;
  typedef logic [1:0] e_t;
  typedef e_t [0:2] arr_t;
  typedef struct packed { arr_t m; } s_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
