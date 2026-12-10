module top(output logic [3:0] w);
  typedef enum logic [1:0] { A, B } e_t;
  assign {w[0], w[1]} = B;
endmodule
