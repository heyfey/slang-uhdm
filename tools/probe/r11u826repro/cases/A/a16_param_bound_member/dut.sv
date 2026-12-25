// § impCopyPatSubstOpTs826 residue: the read parameter's type has a
// parameter bound (`logic [W-1:0] x`).  Golden's reference reaches a clone
// whose bound is folded (INT:4 at `W`); the law binds the package
// parameter's typespec, which keeps the operation.  Binding the module's own
// import copy instead matched this cell but moved 30 equal instances of
// Earlgrey_f49474bc's census (README, export e1b).
package t_pkg;
  parameter int unsigned W = 5;
  typedef struct packed {
    logic [W-1:0] x;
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
