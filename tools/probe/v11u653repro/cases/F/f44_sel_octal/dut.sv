module top(output logic [7:0] w);
  typedef enum logic [5:0] {OA = 6'o17, OB = 6'o20} o_t;
  assign w[5:0] = OA;
  assign w[7:6] = '0;
endmodule
