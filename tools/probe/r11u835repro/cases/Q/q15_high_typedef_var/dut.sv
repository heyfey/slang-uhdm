module top(input logic [7:0] a, output logic signed [31:0] q);
  typedef logic [7:0] b_t;
  b_t arr;
  assign arr = a;
  assign q = $high(arr);
endmodule
