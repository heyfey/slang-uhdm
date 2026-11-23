module top #(parameter int W = 4, parameter type T = logic [W-1:0]) (input logic [2*W-1:0] d, output logic [2*W-1:0] q);
  typedef T [1:0] arr_t;
  typedef arr_t [1:0] arr2_t;
  arr2_t x;
  assign x = {d, d};
  assign q = x[0];
endmodule
