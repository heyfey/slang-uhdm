// v11u550 E/ea06_logic4_to64
module top(output logic [63:0] o);
  typedef enum logic [3:0] {A, B, C} e_t;
  assign o = C;
endmodule
