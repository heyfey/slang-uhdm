typedef struct packed { logic [1:0] a; logic b; } s_t;
module top #(parameter type T = s_t) (input T [1:0] d, output T [1:0] q);
  T [1:0] x;
  assign x = d;
  assign q = x;
endmodule
