// § impCopyPatSubstOpTs826: two members read the same parameter; each
// substituted operation takes its own reference.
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
    u_t     v;
  } h_t;
  localparam h_t H_DEFAULT = '{
    a: 1'b1,
    u: U_DEFAULT,
    v: U_DEFAULT
  };
endpackage
module top import t_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
