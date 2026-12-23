typedef logic [3:0] nib_t;
module top #(parameter type T = nib_t) (input T [1:0] d, output T [1:0] q);
  T [1:0] x;
  assign x = d;
  assign q = x;
endmodule
