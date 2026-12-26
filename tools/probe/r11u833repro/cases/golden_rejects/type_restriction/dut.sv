// § std2023Default833 boundary: a type parameter restriction `type enum` (1800-2023). slang reads it at 1800-2023; Surelog v2.3 rejects it (PA0207).
module sub #(parameter type enum T = logic) (output int o);
  assign o = 1;
endmodule
module top(output int o);
  typedef enum {A, B} e_t;
  sub #(.T(e_t)) u(.o(o));
endmodule
