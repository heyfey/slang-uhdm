// § impCopyPatSubstOpTs826 beside § impSubstCondArmAbstain826v: the read is
// the pattern element itself; the law types it (golden's ref_typespec
// work@top at 10:36).  Pair: a01_tern (the same read as a conditional's arm).
package r_pkg;
  typedef struct packed { logic [1:0] x; logic [2:0] y; } u_t;
  parameter u_t U_DEFAULT = '{x: 2'd1, y: 3'd5};
  typedef struct packed { logic a; u_t u; logic b; } h_t;
  parameter bit SEL = 1;
  parameter u_t U2 = '{x: 2'd2, y: 3'd1};
  localparam h_t H = '{a: 1'b1, u: U_DEFAULT, b: 1'b0};
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
