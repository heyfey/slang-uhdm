module top #(parameter type T = logic [3:0]) (input T [1:0][2:0] d, output T [1:0][2:0] q);
  T [1:0][2:0] x;
  assign x = d;
  assign q = x;
endmodule
