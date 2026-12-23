module top(output logic [3:0] w);
  typedef enum logic [1:0] { A, B } e_t;
  e_t [1:0] e;
  assign e[1] = B;
  assign w = e;
endmodule
