module top(output logic [3:0] w);
  typedef enum logic [1:0] { A = 2'b01, B = 2'b10 } e_t;
  assign w[1:0] = A;
endmodule
