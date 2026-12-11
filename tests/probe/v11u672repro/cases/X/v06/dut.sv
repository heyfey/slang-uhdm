module top(output logic o);
  typedef enum logic [1:0] {A, B, C} e_t;
  e_t e;
  initial o = e.prev[0];
endmodule
