module top(output logic [7:0] w);
  typedef enum logic signed [7:0] {SN = 8'shF0, SP = 8'sh01} s_t;
  assign w = SN;
endmodule
