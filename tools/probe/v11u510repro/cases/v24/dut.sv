package p;
  typedef logic [3:0] nib_t;
endpackage
module top(input logic [7:0] d, output logic [7:0] q);
  typedef p::nib_t [1:0] arr_t;
  arr_t x;
  assign x = d;
  assign q = x;
endmodule
