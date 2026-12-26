typedef enum logic [1:0] {A, B} e_t;
module top(input e_t p, output logic o);
  assign o = (p == A);
endmodule
