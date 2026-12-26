// § std2023Default833: a `union soft` (1800-2023); 1800-2017 rejects it, Surelog v2.3 reads it
module top(input logic [7:0] a, output logic [7:0] o);
  typedef union soft { logic [7:0] w; logic [3:0] n; } u_t;
  u_t u;
  assign u.w = a;
  assign o = u.w;
endmodule
