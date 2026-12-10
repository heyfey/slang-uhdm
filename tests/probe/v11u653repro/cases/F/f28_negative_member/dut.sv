module top(output logic [31:0] w);
  typedef enum int {NEG = -3, POS = 4} sg_t;
  assign w[31:0] = NEG;
endmodule
