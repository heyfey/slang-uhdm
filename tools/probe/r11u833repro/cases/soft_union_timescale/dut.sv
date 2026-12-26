// § std2023Default833 abstention: a 1800-2023 construct beside a `timescale inside a module. Golden reads both;
// slang reads neither reading whole (1800-2017 rejects `soft`, 1800-2023 the directive): the row stays rejected.
module top(input logic [7:0] a, output logic [7:0] o);
`timescale 1ns/10ps
  typedef union soft { logic [7:0] w; logic [3:0] n; } u_t;
  u_t u;
  assign u.w = a;
  assign o = u.w;
endmodule
