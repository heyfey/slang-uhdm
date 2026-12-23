module top(output logic [7:0] w);
  typedef enum logic [3:0] { A = 4'd9, B = 4'd3 } e_t;
  assign w[3:0] = A;
endmodule
