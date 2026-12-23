module top(input logic [23:0] d, output logic [23:0] q);
  typedef logic [3:0] a_t;
  typedef a_t [1:0] b_t;
  typedef b_t [2:0] c_t;
  c_t x;
  assign x = d;
  assign q = x;
endmodule
