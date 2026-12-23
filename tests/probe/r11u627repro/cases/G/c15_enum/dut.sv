typedef enum logic [1:0] {A, B, C} d_t;
module top #(parameter type T = d_t) (output logic [1:0] o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0];
endmodule
