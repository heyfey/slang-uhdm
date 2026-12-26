// § std2023Default833 pair (v11u833): a `timescale inside a module beside a `union packed`; 1800-2017 reads both, the law does not fire
module top(input logic [7:0] a, output logic [7:0] o);
`timescale 1ns/10ps
  typedef union packed { logic [7:0] w; logic [7:0] n; } u_t;
  u_t u;
  assign u.w = a;
  assign o = u.w;
endmodule
