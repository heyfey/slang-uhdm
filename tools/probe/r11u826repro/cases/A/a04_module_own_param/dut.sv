// § impCopyPatSubstOpTs826 abstains: the module's OWN localparam reading
// U_DEFAULT; golden shares the import copy's Rhs object there (residue).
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
endpackage
module top import t_pkg::*; (output logic o);
  localparam h_t H_DEFAULT = '{
    a: 1'b1,
    u: U_DEFAULT,
    default: '0
  };
  assign o = 1'b0;
endmodule
