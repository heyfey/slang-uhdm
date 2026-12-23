typedef enum logic [1:0] {A, B, C} e_t;
module top #(parameter type T = e_t) (input T [1:0] d, output T [1:0] q);
  T [1:0] x;
  assign x = d;
  assign q = x;
endmodule
