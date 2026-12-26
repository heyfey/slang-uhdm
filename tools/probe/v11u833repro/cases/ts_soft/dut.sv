// § std2023Default833 pair (v11u833): a `timescale inside a module beside a `union soft`; 1800-2017 rejects `soft`, the 1800-2023 reading rejects the directive
module top(input logic [7:0] a, output logic [7:0] o);
`timescale 1ns/10ps
  typedef union soft { logic [7:0] w; logic [3:0] n; } u_t;
  u_t u;
  assign u.w = a;
  assign o = u.w;
endmodule
