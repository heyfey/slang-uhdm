// r11u495 grid SP (parameter), cell sp01: PACKAGE unpacked-array parameters
// sized by a package parameter, a literal and a range (the ibex PmpCfgRst
// shape), read from a module through the package scope.
package sp01_pk;
  parameter int N = 3;
  typedef struct packed { logic [3:0] t; logic a; } ent_t;
  parameter ent_t TBL [N] = '{'{t: 4'h1, a: 1'b1}, '{t: 4'h2, a: 1'b0}, '{t: 4'h3, a: 1'b1}};
  parameter int LIT [2] = '{7, 9};
  parameter int RNG [0:N-1] = '{1, 2, 3};
  parameter int MUL [N*2] = '{1, 2, 3, 4, 5, 6};
endpackage
module sp01_pkg_param (input logic [1:0] s, output logic [3:0] o, output int p, q, r);
  assign o = sp01_pk::TBL[s].t;
  assign p = sp01_pk::LIT[s[0]];
  assign q = sp01_pk::RNG[s];
  assign r = sp01_pk::MUL[s];
endmodule
