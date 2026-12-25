// § impCopyPatSubstOpTs826: two importing modules (one instantiated in a
// generate loop); each definition listing's copy takes its own reference.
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
  parameter h_t H_DEFAULT = '{
    a: 1'b1,
    u: U_DEFAULT,
    default: '0
  };
endpackage
module sub import t_pkg::*; (output logic o);
  assign o = H_DEFAULT.b;
endmodule
module top import t_pkg::*; (output logic o);
  for (genvar i = 0; i < 3; i++) begin : g
    logic w;
    sub u_s (.o(w));
  end
  assign o = g[0].w;
endmodule
