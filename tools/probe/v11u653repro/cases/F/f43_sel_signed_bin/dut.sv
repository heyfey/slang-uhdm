module top(output logic [7:0] w);
  typedef enum logic signed [3:0] {SB = 4'sb1010, SC = 4'sb0001} s_t;
  assign w[3:0] = SB;
  assign w[7:4] = '0;
endmodule
