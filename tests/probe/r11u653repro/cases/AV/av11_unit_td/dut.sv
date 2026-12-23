typedef enum logic [7:0] { A = 8'h3c, B = 8'd2 } e_t;
module top(output logic [7:0] w);
  e_t e;
  assign e = A;
  assign w = e;
endmodule
