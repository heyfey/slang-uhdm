// § impCopyPatSubstOpTs826 does not reach: a whole-parameter read
// `V_DEFAULT = U_DEFAULT` (not a pattern element); golden substitutes, ours
// keeps a ref_obj (residue of another site).
package t_pkg;
  typedef struct packed {
    logic [1:0] x;
    logic [2:0] y;
  } u_t;
  parameter u_t U_DEFAULT = '{
    x: '0,
    y: {3{1'b1}}
  };
  localparam u_t V_DEFAULT = U_DEFAULT;
endpackage
module top import t_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
