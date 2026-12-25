// § impSubstCondArmAbstain826v residue: the read is an arm of a conditional.
// Golden folds `SEL ? U_DEFAULT : U2` to the picked arm and types that one
// operation (ref_typespec work@top); ours keeps both arms (a base cause), so
// § impCopyPatSubstOpTs826 abstains here (it typed the U2 arm too, an
// operation golden does not have).  Pair: a01_plain.
package r_pkg;
  typedef struct packed { logic [1:0] x; logic [2:0] y; } u_t;
  parameter u_t U_DEFAULT = '{x: 2'd1, y: 3'd5};
  typedef struct packed { logic a; u_t u; logic b; } h_t;
  parameter bit SEL = 1;
  parameter u_t U2 = '{x: 2'd2, y: 3'd1};
  localparam h_t H = '{a: 1'b1, u: SEL ? U_DEFAULT : U2, b: 1'b0};
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
