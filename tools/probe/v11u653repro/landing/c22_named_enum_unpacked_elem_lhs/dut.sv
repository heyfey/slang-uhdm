module top(output logic [7:0] o);
  typedef enum logic [1:0] {A = 2'd1, B = 2'd2} e_t;
  logic [1:0] x [2];
  assign x[0] = A;
  assign x[1] = B;
  assign o = x[0];
endmodule
