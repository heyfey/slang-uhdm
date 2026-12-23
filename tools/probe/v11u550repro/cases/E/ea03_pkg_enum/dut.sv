// v11u550 E/ea03_pkg_enum
package p;
  typedef enum logic [3:0] {PA = 2, PB} pe_t;
endpackage
module top(output logic [31:0] o, output logic [31:0] o2);
  import p::*;
  assign o = PB;
  assign o2 = p::PA;
endmodule
