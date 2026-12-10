module top(output logic [7:0] q);
  typedef enum logic [7:0] { B = 8'h3c } e_t;
  assign q[7:0] = B;
endmodule
