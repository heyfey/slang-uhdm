module top(output logic o);
  typedef enum {A, B, C} e_t;
  localparam bit [C:0] P = 3'b101;
  assign o = P[0];
endmodule
