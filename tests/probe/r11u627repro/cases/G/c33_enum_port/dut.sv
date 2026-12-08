typedef enum logic [1:0] {A, B, C} d_t;
module top #(parameter type T = d_t) (input T [3:0] x, output logic [1:0] o);
  assign o = x[0];
endmodule
