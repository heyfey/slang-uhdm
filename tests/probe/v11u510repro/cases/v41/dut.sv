module top #(parameter int N = 2) (input logic [4*N-1:0] d, output logic [4*N-1:0] q);
  typedef logic [3:0] a_t;
  typedef a_t [N-1:0] arr_t;
  arr_t x;
  assign x = d;
  assign q = x;
endmodule
