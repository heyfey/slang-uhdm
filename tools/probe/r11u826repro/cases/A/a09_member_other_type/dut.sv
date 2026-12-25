// § impCopyPatSubstOpTs826: the member is `logic [4:0]`, golden's reference
// is still onto u_t: the READ parameter's type, not the member's.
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
    logic       a;
    logic [4:0] u;
    logic       b;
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
