// residue of § pkgEnumArrayTdAgg646 (tools/probe/r11u646repro/README.md)
package p;
  typedef struct packed {logic [1:0] a;} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut(output logic [1:0] y);
  localparam p::arr_t P = {2'd0, 2'd1, 2'd2};
  assign y = P[0];
endmodule
