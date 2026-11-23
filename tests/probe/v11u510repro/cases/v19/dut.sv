module top #(parameter type T = logic [0:3]) (input T [0:1] d, output T [0:1] q);
  T [0:1] x;
  assign x = d;
  assign q = x;
endmodule
