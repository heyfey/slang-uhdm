typedef enum logic [1:0] {A, B, C} e_t;
module top #(parameter type T = e_t) (output logic o);
  T [3:0] x;
  assign x = '0;
endmodule
