typedef enum logic [1:0] {A, B, C} e_t;
module top #(parameter type T = e_t) (input T [3:0] i, j, output logic o);
  assign o = i[0][0] ^ j[0][0];
endmodule
