// § impCopyPatSubstOpTs826 with § impSubstAliasAbstain826v: the read
// parameter's type is the struct's own typedef; the law binds
// `r_pkg::u_t`, golden's name there.  Pair: a02_alias (U3 typed `uu_t`).
package r_pkg;
  typedef struct packed { logic [1:0] x; logic [2:0] y; } u_t;
  parameter u_t U_DEFAULT = '{x: 2'd1, y: 3'd5};
  typedef struct packed { logic a; u_t u; logic b; } h_t;
  typedef u_t uu_t;
  parameter u_t U3 = '{x: 2'd3, y: 3'd3};
  localparam h_t H = '{a: 1'b1, u: U3, b: 1'b0};
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
