// Not this pass's law (the prim_subreg kin of group B): a `?:` over enum
// parameters folds INT:0 in golden (ExprEval's vpiConditionOp), ours UINT:0
// at the param_assign constants 17:45 and 10:36.  Unchanged.
package p_pkg;
  typedef enum logic [2:0] {
    SwAccessRW  = 3'd0,
    SwAccessRO  = 3'd1,
    SwAccessW1S = 3'd4,
    SwAccessW0C = 3'd5
  } sw_access_e;
endpackage
module arb import p_pkg::*; #(
  parameter sw_access_e SwAccess = SwAccessRW
) (output logic o);
  assign o = (SwAccess == SwAccessRO);
endmodule
module shadow import p_pkg::*; #(
  parameter sw_access_e SwAccess = SwAccessRW
) (output logic o);
  localparam sw_access_e InvertedSwAccess = (SwAccess == SwAccessW1S) ? SwAccessW0C :
                                            (SwAccess == SwAccessW0C) ? SwAccessW1S : SwAccess;
  logic a, b;
  arb #(.SwAccess(SwAccess)) u_a (.o(a));
  arb #(.SwAccess(InvertedSwAccess)) u_b (.o(b));
  assign o = a ^ b;
endmodule
module top (output logic o);
  shadow u_s (.o(o));
endmodule
