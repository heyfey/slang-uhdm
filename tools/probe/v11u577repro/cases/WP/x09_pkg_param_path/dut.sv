// § ipsWidthPathTrailBare577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
package p;
  typedef struct packed { int unsigned w; int unsigned o; } u_t;
  parameter u_t U = '{w: 4, o: 2};
endpackage
module dut (input logic [7:0] i, output logic [3:0] o);
  typedef struct packed { logic [7:0] id; logic [7:0] ad; } r_t;
  r_t r;
  assign r = '{id: i, ad: i};
  always_comb o = r.id[0 +: p::U.w];
endmodule
