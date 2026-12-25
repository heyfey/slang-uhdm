// § impCopyPatSubstOpTs826 beside § impSubstCondArmAbstain826v: a read under
// a cast (`u_t'(U_DEFAULT)`, the shape of Earlgrey_f49474bc's
// `cap_t'(ROOT_DECODED_CAP_TX)`) keeps the law: golden types the
// substituted operation in work@top's import copy (4:26).  The verifier's
// first fix (only a pattern element) abstained here and lost one of the
// row's 179 references; the fix abstains only for a conditional's arm.
package r_pkg;
  typedef struct packed { logic [1:0] x; logic [2:0] y; } u_t;
  parameter u_t U_DEFAULT = '{x: 2'd1, y: 3'd5};
  parameter u_t H = u_t'(U_DEFAULT);
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
