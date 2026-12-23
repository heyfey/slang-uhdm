typedef enum logic [1:0] {A, B, C} e_t;
module top #(parameter type T = e_t) (input T [3:0] i, output logic o);
  T [1:0] x;
  assign x = '0;
  assign o = i[0][0];
endmodule
