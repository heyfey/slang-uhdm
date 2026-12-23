module top(output logic [7:0] o);
  typedef enum logic [1:0] {A = 2'd1, B = 2'd2} e_t;
  struct packed { logic [1:0] m; logic [5:0] r; } x;
  assign x.m = A;
  assign o = x;
endmodule
