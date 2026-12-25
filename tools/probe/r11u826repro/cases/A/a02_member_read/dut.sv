// § impCopyPatSubstOpTs826: `u: U_DEFAULT` in the import copy of H_DEFAULT
// (work@top's definition listing) is golden's substituted operation with a
// ref_typespec (work@top) onto t_pkg::u_t.  Not equal as a whole: the
// package's own listings substitute too (ours keeps ref_obj / a constant),
// and the elaborated copy folds in ours.
package t_pkg;
  typedef struct packed {
    logic [1:0] x;
    logic [2:0] y;
  } u_t;
  parameter u_t U_DEFAULT = '{
    x: '0,
    y: {3{1'b1}}
  };
  typedef struct packed {
    logic   a;
    u_t     u;
    logic   b;
  } h_t;
  localparam h_t H_DEFAULT = '{
    a: 1'b1,
    u: U_DEFAULT,
    default: '0
  };
endpackage
module top import t_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
