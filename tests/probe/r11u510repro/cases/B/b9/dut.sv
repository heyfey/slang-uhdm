module top #(parameter type T = logic) (input T [3:0] d, output T [3:0] q);
  T [3:0] x;
  assign x = d;
  assign q = x;
endmodule
