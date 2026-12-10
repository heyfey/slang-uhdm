module top(output logic [7:0] o);
  typedef enum logic [1:0] {A = 2'd1, B = 2'd2} e_t;
  e_t [3:0] v;
  assign v[0] = A;
  assign v[1] = B;
  assign o = v;
endmodule
