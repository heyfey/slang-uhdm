// § impCopyPatSubstOpTs826: a positional element reading U_DEFAULT.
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
    1'b1,
    U_DEFAULT,
    1'b0
  };
endpackage
module top import t_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
