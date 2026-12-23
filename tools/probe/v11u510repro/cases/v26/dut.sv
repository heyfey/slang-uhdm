module top(input logic [23:0] d, output logic [23:0] q);
  typedef logic [3:0] a_t;
  typedef a_t [1:0][2:0] b_t;
  b_t x;
  assign x = d;
  assign q = x;
endmodule
